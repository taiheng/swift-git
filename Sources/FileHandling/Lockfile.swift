//
//  Lockfile.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-12.
//

import Foundation
import System

enum LockfileError: Error {
    case missingParent
    case noPermission
    case staleLock
}

struct Lockfile {
    let path: URL
    let fileManager: FileManager
    var lockPath: URL {
        path.appendingPathExtension("lock")
    }
    private(set) var lockfileDescriptor: FileDescriptor?

    public init(path: URL, fileManager: FileManager = .default) {
        self.path = path
        self.fileManager = fileManager
    }

    mutating func holdForUpdate() throws -> Bool {
        guard lockfileDescriptor == nil else { return true }
        guard let lockFilePath = FilePath(path) else { return false }

        do {
            self.lockfileDescriptor = try FileDescriptor.open(lockFilePath, FileDescriptor.AccessMode.writeOnly, options: [.exclusiveCreate, .exclusiveLock])
        } catch let error {
            print(error)
            return false
        }

        return true
    }

    func write(_ contents: String) throws {
        guard let fileDescriptor = self.lockfileDescriptor else {
            throw LockfileError.staleLock
        }

        guard let contentData = contents.data(using: .utf8) else {
            throw BlobError.contentError
        }
        _ = try contentData.withUnsafeBytes { buffer in
            try fileDescriptor.write(buffer)
        }
    }

    func commit() throws {
        guard let fileDescriptor = self.lockfileDescriptor else {
            throw LockfileError.staleLock
        }

        try fileDescriptor.close()
        try fileManager.replaceItem(at: path, withItemAt: lockPath, backupItemName: nil, options: [], resultingItemURL: nil)
    }
}
