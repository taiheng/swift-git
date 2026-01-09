//
//  Workspace.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-01.
//

import Foundation

struct Workspace {
    let fileHandler: FileHandler
    let path: String
    let ignore = [".git", ".build", ".swiftpm", ".DS_Store"]

    init(fileHandler: FileHandler = FileHandler(), path: String = "") {
        self.fileHandler = fileHandler
        self.path = path
    }

    func listFiles() -> [String] {
        let listing = fileHandler.listFiles(at: path)

        return listing.filter { path in
            !ignore.map {
                path.hasPrefix($0)
            }.reduce(false) { return $0 || $1 }
        }
    }

    func fileData(at path: String) -> Data? {
        fileHandler.contents(atPath: path)
    }
}
