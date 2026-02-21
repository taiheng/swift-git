//
//  Entry.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-04.
//

import Foundation
import CryptoKit

extension Tree {
    struct Entry: Identifiable {
        let id: Insecure.SHA1Digest
        let path: String
        let permissions: Int
    }
}
