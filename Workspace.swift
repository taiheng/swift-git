//
//  Workspace.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-01.
//

import Foundation

struct Workspace {
    let fileManager: FileManager
    let path: String
    let ignore = [".git", ".build", ".swiftpm", ".DS_Store"]

    init(fileManager: FileManager, path: String = "") {
        self.fileManager = fileManager
        self.path = path
    }

    func listFiles() -> [String] {
        let listing = fileManager.listFiles(at: path)

        return listing.filter { path in
            !ignore.map {
                path.hasPrefix($0)
            }.reduce(false) { return $0 || $1 }
        }
    }

    func fileData(at path: String) -> Data? {
        fileManager.contents(atPath: path)
    }

    func filePermissions(at path: String) -> Int {
        let attributes = (try? fileManager.attributesOfItem(atPath: path)) as? NSDictionary

        let permissions = attributes?.filePosixPermissions()

        return permissions ?? 0
    }
}
