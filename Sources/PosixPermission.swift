//
//  PosixPermission.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-02-21.
//

struct FilePermission: OptionSet {
    let rawValue: Int

    static let userReadable = FilePermission(rawValue: 1 << 8)
    static let userWritable = FilePermission(rawValue: 1 << 7)
    static let userExecutable = FilePermission(rawValue: 1 << 6)

    static let groupReadable = FilePermission(rawValue: 1 << 5)
    static let groupWritable = FilePermission(rawValue: 1 << 4)
    static let groupExecutable = FilePermission(rawValue: 1 << 3)

    static let otherReadable = FilePermission(rawValue: 1 << 2)
    static let otherWritable = FilePermission(rawValue: 1 << 1)
    static let otherExecutable = FilePermission(rawValue: 1 << 0)
}

extension Int {
    var isUserExecutable: Bool {
        let permission = FilePermission(rawValue: self)
        return permission.contains(.userExecutable)
    }
}
