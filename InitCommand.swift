//
//  InitCommand.swift
//  BuildingGit
//
//  Created by Tai Heng on 2025-07-31.
//

import ArgumentParser
import Foundation

enum InitError: Error {
    case invalidPath
}

struct InitCommand: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "init"
    )

    @Argument(help: "The path to the repository to initialize.")
    var path: String?

    mutating func run() throws {
        let initHelper = FileHandler()
        let gitPath = initHelper.repoURL(from: path ?? "")
        print("Initializing empty .git repository at \(gitPath.absoluteString)")

        try ["objects", "refs"].forEach { subdir in
            let gitDirectoryURL = gitPath.appending(path: subdir)
            try initHelper.createDirectory(at: gitDirectoryURL)
        }
    }
}
