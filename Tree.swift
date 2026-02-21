//
//  Tree.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-04.
//

import Foundation
import CryptoKit

struct Tree: Storable {
    let type: ObjectType = .tree

    let entries: [Entry]
    var data: Data

    private struct Constants {
        static let regularMode = "100644"
        static let executableMode = "100755"
    }

    init(entries: [Entry]) throws {
        self.entries = entries


        let treeContent = entries.sorted { a, b in
            a.path < b.path
        }.compactMap { (entry) -> Data? in
            let fileMode = entry.permissions.isUserExecutable ? Constants.executableMode : Constants.regularMode
            guard var data = "\(fileMode) \(entry.path)\0".data(using: .utf8) else { return nil }
            data.append(contentsOf: entry.id)
            return data
        }.reduce(Data()) { partialResult, dataSegment in
            var partialResult = partialResult
            partialResult.append(dataSegment)
            return partialResult
        }

        self.data = treeContent
    }
}
