//
//  Storable.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-05.
//

import Foundation
import CryptoKit

enum BlobError: Error {
    case digestError
    case contentError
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
