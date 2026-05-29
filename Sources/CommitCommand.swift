//
//  CommitCommand.swift
//  jit
//
//  Created by Tai Heng on 2025-07-31.
//

import ArgumentParser
import Foundation

enum CommitError: Error, CustomStringConvertible {
    case missingName
    case missingEmail

    var description: String {
        switch self {
        case .missingName:
            return "Missing GIT_AUTHOR_NAME in environment"

        case .missingEmail:
            return "Missing GIT_AUTHOR_EMAIL in environment"
        }
    }
}

struct CommitCommand: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "commit"
    )

    mutating func run() throws {
        let foundationEnv = ProcessInfo().environment

        guard let name = foundationEnv["GIT_AUTHOR_NAME"] else {
            throw CommitError.missingName
        }
        guard let email = foundationEnv["GIT_AUTHOR_EMAIL"] else {
            throw CommitError.missingEmail
        }

        let pathBuilder = PathBuilder()
        let fileManager = FileManager()
        let workspace = Workspace(fileManager: fileManager)
        let database = Database(fileManager: fileManager, path: pathBuilder.objectPath())
        let refs = Refs(fileManager: fileManager, pathBuilder: pathBuilder)

        let files = workspace.listFiles()

        let entries = try files.compactMap { (file) -> Tree.Entry? in
            guard let data = workspace.fileData(at: file) else { return nil }
            guard let blob = try? Blob(data) else { return nil }
            let permissions = workspace.filePermissions(at: file)
            let entryID = try database.store(blob: blob)

            return Tree.Entry(id: entryID, path: file, permissions: permissions)
        }

        let tree = Tree(entries: entries)
        let treeID = try tree.traverse(closure: database.store)

        let parent = refs.readHead()
        let author = Author(name: name, email: email, timestamp: .now)
        let stdin = FileHandle.standardInput
        let message = String(data: stdin.availableData, encoding: .utf8) ?? ""

        let commit = try Commit(parent: parent, treeID: treeID.hexEncodedString, author: author, message: message)
        let commitID = try database.store(blob: commit)

        let repoURL = pathBuilder.repoURL()
        let headURL = repoURL.appending(path: "HEAD")
        try commitID.hexEncodedString.write(to: headURL,
                                            atomically: true,
                                            encoding: .utf8)

        try? refs.updateHead(commitID: commitID.hexEncodedString)

        if parent == nil {
            print("(root-commit) \(commitID)")
            print(commit.message)
        } else {
            print("\(commitID)")
            print(commit.message)
        }
    }
}
