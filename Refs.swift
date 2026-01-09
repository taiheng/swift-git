//
//  Refs.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-07.
//

import Foundation

struct Refs {
    let fileHandler: FileHandler
    let path: String

    init(fileHandler: FileHandler, path: String = ".git") {
        self.fileHandler = fileHandler
        self.path = path
    }

    func updateHead(commitID: String) throws {
        let headURL = fileHandler.headPath()
        try commitID.write(to: headURL,
                           atomically: true,
                           encoding: .utf8)
    }

    func readHead() -> String? {
        let headPath = fileHandler.headPath()

        guard let headData = fileHandler.contents(atPath: headPath.relativePath) else { return nil }
        guard let headString = String(data: headData, encoding: .utf8) else { return nil }

        return headString
    }
}
