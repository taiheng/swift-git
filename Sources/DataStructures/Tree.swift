//
//  Tree.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-04.
//

import Collections
import Foundation
import CryptoKit

protocol TreeNode {
    var mode: String { get }
    var id: Insecure.SHA1Digest? { get set }
}

class Tree: Storable, TreeNode {
    var id: Insecure.SHA1Digest?
    let type: ObjectType = .tree
    var mode: String {
        Constants.folderMode
    }

    var entries: OrderedDictionary<String, any TreeNode> = [:]
    var data: Data {
        let contentData = entries.compactMap { (key, value) in
            guard var data = "\(value.mode) \(key)\0".data(using: .utf8),
                  let id = value.id else {
                fatalError("Could not generate entry data for \(key) \(value)")
            }
            data.append(contentsOf: id)
            return data
        }.reduce(Data()) { partialResult, dataSegment in
            var partialResult = partialResult
            partialResult.append(dataSegment)
            return partialResult
        }

        return contentData
    }

    struct Constants {
        static let regularMode = "100644"
        static let executableMode = "100755"
        static let folderMode = "40000"
    }

    init() {}

    init(entries: OrderedDictionary<String, any TreeNode>) {
        self.entries = entries
    }

    init(entries: [Entry]) {
        entries.sorted { a, b in
            a.path < b.path
        }.forEach { entry in
            self.addEntry(entry, withParents: entry.parents)
        }
    }

    private func addEntry(_ entry: Entry, withParents parents: [String]) {
        if let parent = parents.first {
            guard let tree = entries[parent, default: Tree()] as? Tree else { fatalError("\(parent) is a node but should be a tree") }
            tree.addEntry(entry, withParents: Array(parents.dropFirst()))
            entries[parent] = tree
        } else {
            entries[entry.basename] = entry
        }
    }

    @discardableResult
    func traverse(closure: ((_: any Storable) throws -> Insecure.SHA1Digest)) throws -> Insecure.SHA1Digest {
        try entries.values.forEach { value in
            guard let value = value as? Tree else { return }
            try value.traverse(closure: closure)
        }

        let id = try closure(self)
        self.id = id

        return id
    }
}
