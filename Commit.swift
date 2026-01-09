//
//  Commit.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-05.
//

import Foundation
import CryptoKit

struct Commit: Storable {
    let type: ObjectType = .commit
    let treeID: String
    let author: Author
    let message: String
    let data: Data

    init(treeID: String, author: Author, message: String) throws {
        self.treeID = treeID
        self.author = author
        self.message = message

        var contentLines: [String] = [
            "tree \(treeID)"
        ]

        contentLines.append(contentsOf: [
            "author \(author.description)",
            "committer \(author.description)",
            "",
            "\(message)"
        ])

        let content = contentLines.joined(separator: "\n")

        guard let contentData = content.data(using: .utf8) else { throw BlobError.digestError }

        self.data = contentData
    }
}
