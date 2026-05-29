//
//  TreeTests.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-05-28.
//

import Foundation
import CryptoKit
import Testing
@testable import jit

struct TreeTests {
    @Test func testBuildsTreeCorrectly() async throws {
        let entries = [
            Tree.Entry(id: Insecure.SHA1.hash(data: ([0xDE, 0xAD, 0xBE, 0xEF] as [UInt8])), path: "hello.txt", permissions: 42),
            Tree.Entry(id: Insecure.SHA1.hash(data: ([0xDE, 0xAD, 0xBE, 0xEF] as [UInt8])), path: "world.txt", permissions: 42),
            Tree.Entry(id: Insecure.SHA1.hash(data: ([0xDE, 0xAD, 0xBE, 0xEF] as [UInt8])), path: "foo/bar/hello.txt", permissions: 42),
            Tree.Entry(id: Insecure.SHA1.hash(data: ([0xDE, 0xAD, 0xBE, 0xEF] as [UInt8])), path: "bin/jit", permissions: 42),
            Tree.Entry(id: Insecure.SHA1.hash(data: ([0xDE, 0xAD, 0xBE, 0xEF] as [UInt8])), path: "foo/bar.txt", permissions: 42),
        ]

        let tree = Tree(entries: entries)
        let treeID = try tree.traverse(closure: TestDatabase().store)

        #expect(treeID.hexEncodedString == "63ad5a1e6d8149fb24057c6eff9691d671b0a80e")
    }
}
