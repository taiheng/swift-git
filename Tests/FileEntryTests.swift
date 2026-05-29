//
//  TreeEntryTests.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-05-25.
//

import Foundation
import Testing
@testable import jit

struct TreeEntryTests {
    @Test func testHasCorrectParentDirectories() async throws {
        let entry = Tree.Entry(id: nil, path: "foo/bar/baz/jit/test.txt", permissions: 42)
        let parents = entry.parents

        #expect(parents == ["foo", "bar", "baz", "jit"])
    }

    @Test func testHasCorrectBaseName() async throws {
        let entry = Tree.Entry(id: nil, path: "foo/bar/baz/jit/test.txt", permissions: 42)
        let baseName = entry.basename

        #expect(baseName == "test.txt")
    }

    @Test func testEmptyParentDirectories() async throws {
        let entry = Tree.Entry(id: nil, path: "test.txt", permissions: 42)
        let parents = entry.parents

        #expect(parents == [])
    }

    @Test func testEmptyParentDirectoriesCorrectBaseName() async throws {
        let entry = Tree.Entry(id: nil, path: "test.txt", permissions: 42)
        let baseName = entry.basename

        #expect(baseName == "test.txt")
    }

    @Test func testExecutableMode() {
        let entry = Tree.Entry(id: nil, path: "test.txt", permissions: 0o100755)

        #expect(entry.mode == Tree.Constants.executableMode)
    }

    @Test func testRegularMode() {
        let entry = Tree.Entry(id: nil, path: "test.txt", permissions: 0o100644)

        #expect(entry.mode == Tree.Constants.regularMode)
    }
}
