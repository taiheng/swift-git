//
//  Workspace.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-01.
//

import Foundation
import System

enum WorkspaceError: Error, CustomStringConvertible {
    case fileStatError(path: String)

    var description: String {
        switch self {
        case .fileStatError(let path):
            return "Unable to stat file \(path)"
        }
    }
}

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

    func statFile(path: String) throws(WorkspaceError) -> Stat {
        var path = path
        var result: Int32 = 0
        var fileStat: Stat

        let statStruct = UnsafeMutablePointer<stat>.allocate(capacity: 1)
        defer { statStruct.deallocate() }

        result = stat(path, statStruct)

        if result != -1 {
            print(path)
            print(statStruct.pointee)
            fileStat = Stat(stat: statStruct.pointee)
        } else {
            perror("stat:")
            throw .fileStatError(path: path)
        }

        return fileStat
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
