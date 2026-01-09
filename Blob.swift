//
//  Blob.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-01.
//

import Foundation
import CryptoKit

struct Blob: Storable {
    let type: ObjectType = .blob
    let data: Data

    init(_ data: Data) throws {
        self.data = data
    }
}
