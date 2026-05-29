//
//  Entry.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-04.
//

import Foundation
import CryptoKit
import System

extension Tree {
    struct Entry: TreeNode {
        var id: Insecure.SHA1Digest?
        let path: String
        let permissions: Int
        var mode: String {
            permissions.isUserExecutable ? Tree.Constants.executableMode : Tree.Constants.regularMode
        }

        init(id: Insecure.SHA1Digest?, path: String, permissions: Int) {
            self.id = id
            self.path = path
            self.permissions = permissions
        }
    }
}

extension Tree.Entry: Equatable {}

extension Tree.Entry {
    var basename: String {
        let filePath = FilePath(path)
        return filePath.lastComponent?.description ?? ""
    }

    var parents: [String] {
        let filePath = FilePath(path)
        return filePath.removingLastComponent().components.map(\.description)
    }
}
