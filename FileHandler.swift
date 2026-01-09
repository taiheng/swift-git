//
//  FileHandler.swift
//  BuildingGit
//
//  Created by Tai Heng on 2025-07-31.
//

import Foundation

struct FileHandler {
    let fileManager: FileManager

    init(fileManager: FileManager = .default) {
        self.fileManager = fileManager
    }

    func repoURL(from relativePath: String = "") -> URL {
        let currentDirectory = fileManager.currentDirectoryPath
        let currentDirectoryURL = URL(fileURLWithPath: currentDirectory)
        let projectURL = currentDirectoryURL.appending(path: relativePath)

        let repoURL = projectURL.appending(path: ".git")

        print(repoURL.baseURL?.absoluteString ?? "")
        return repoURL
    }

    func objectPath() -> URL {
        return repoURL().appending(path: "objects")
    }

    func refsPath() -> URL {
        return repoURL().appending(path: "refs")
    }

    func headPath() -> URL {
        return repoURL().appending(path: "HEAD")
    }

    func createDirectory(at url: URL) throws {
        try fileManager.createDirectory(at: url, withIntermediateDirectories: true)
    }

    func listFiles(at path: String = "") -> [String] {
        let path = path.isEmpty ? fileManager.currentDirectoryPath : path
        guard let enumerator = fileManager.enumerator(atPath: path) else { return [] }

        var listing: [String] = []

        while let item = enumerator.nextObject() as? String {
            var isDirectory: ObjCBool = false
            guard fileManager.fileExists(atPath: item, isDirectory: &isDirectory) else { continue }

            guard !isDirectory.boolValue else { continue }

            listing.append(item)
        }

        return listing
    }

    func contents(atPath path: String) -> Data? {
        return fileManager.contents(atPath: path)
    }
}
