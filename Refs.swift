//
//  Refs.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-07.
//

import Foundation

struct Refs {
    let fileManager: FileManager
    let pathBuilder: PathBuilder
    let path: String

    init(fileManager: FileManager, pathBuilder: PathBuilder, path: String = ".git") {
        self.fileManager = fileManager
        self.pathBuilder = pathBuilder
        self.path = path
    }

    func updateHead(commitID: String) throws {
        let headURL = pathBuilder.headPath()
        var lockfile = Lockfile(path: headURL)

        let isLocked = try lockfile.holdForUpdate()
        guard isLocked else { return }
        try lockfile.write(commitID)
        try lockfile.commit()
    }

    func readHead() -> String? {
        let headPath = pathBuilder.headPath()

        guard let headData = fileManager.contents(atPath: headPath.relativePath) else { return nil }
        guard let headString = String(data: headData, encoding: .utf8) else { return nil }

        return headString.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
