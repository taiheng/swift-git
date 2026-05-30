//
//  Stat.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-05-30.
//

import Foundation
import System

struct Stat {
    let dev: Int
    let ino: Int
    let mode: Int
    let uid: Int
    let gid: Int
    let mTimeSec: timespec
    let cTime: timespec
    let size: Int

    init(stat: stat) {
        self.dev = Int(stat.st_dev)
        self.ino = Int(stat.st_ino)
        self.mode = Int(stat.st_mode)
        self.uid = Int(stat.st_uid)
        self.gid = Int(stat.st_gid)
        self.mTimeSec = stat.st_mtimespec
        self.cTime = stat.st_ctimespec
        self.size = Int(stat.st_size)
    }
}
