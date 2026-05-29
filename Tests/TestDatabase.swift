//
//  TestDatabase.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-05-28.
//

import CryptoKit
import Foundation
@testable import jit

struct TestDatabase {
    func store(blob: any Storable) throws -> Insecure.SHA1Digest {
        let content = "\(blob.type) \(blob.data.count)\0"

        guard var contentData = content.data(using: .utf8) else { throw BlobError.digestError }
        contentData.append(blob.data)
        let hash = Insecure.SHA1.hash(data: contentData)

        return hash
    }
}
