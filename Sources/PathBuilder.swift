//
//  PathBuilder.swift
//  BuildingGit
//
//  Created by Tai Heng on 2025-07-31.
//

import Foundation

struct PathBuilder {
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
}

extension FileManager {
    func listFiles(at path: String) -> [String] {
        let path = path.isEmpty ? currentDirectoryPath : path
        guard let enumerator = enumerator(atPath: path) else { return [] }

        var listing: [String] = []

        while let item = enumerator.nextObject() as? String {
            var isDirectory: ObjCBool = false
            guard fileExists(atPath: item, isDirectory: &isDirectory) else { continue }

            guard !isDirectory.boolValue else { continue }

            listing.append(item)
        }

        return listing
    }
}
