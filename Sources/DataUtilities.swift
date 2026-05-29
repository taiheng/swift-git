//
//  DataUtilities.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-05-28.
//

import Foundation

extension ContiguousBytes {
    var hexEncodedString: String {
        var byteBuffer: [UInt8] = []
        self.withUnsafeBytes { buffer in
            byteBuffer.append(contentsOf: buffer)
        }
        let hashString = byteBuffer.map { String(format: "%02x", $0) }.joined()
        return hashString
    }
}
