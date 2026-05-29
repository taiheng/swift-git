//
//  Storable.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-05.
//

import Foundation
import CryptoKit

enum BlobError: Error, CustomStringConvertible {
    case digestError
    case contentError

    var description: String {
        switch self {
        case .digestError:
            return "Could not generate SHA1 digest for blob."

        case .contentError:
            return "Blob could not be encoded to utf8 data"
        }
    }
}

enum ObjectType: String {
    case blob
    case tree
    case commit
}

protocol Storable {
    var type: ObjectType { get }
    var data: Data { get }
}
