//
//  Database.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-01.
//

import CryptoKit
import Foundation
import SwiftZlib

struct Database {
    let fileManager: FileManager
    let path: URL

    init(fileManager: FileManager, path: URL) {
        self.fileManager = fileManager
        self.path = path
    }

    func store(blob: any Storable) throws -> Insecure.SHA1Digest {
        let content = "\(blob.type) \(blob.data.count)\0"

        guard var contentData = content.data(using: .utf8) else { throw BlobError.digestError }
        contentData.append(blob.data)
        let hash = Insecure.SHA1.hash(data: contentData)

        writeObjectID(hash.hexEncodedString, content: contentData)

        return hash
    }

    private func writeObjectID(_ id: String, content: Data) {
        let baseURL = path
        let folderName = id[...String.Index(utf16Offset: 1, in: id)]
        let fileName = id[String.Index(utf16Offset: 2, in: id)...]
        let folderURL = baseURL.appending(component: folderName)
        let fileURL = folderURL.appending(component: fileName)

        let fileExists = fileManager.fileExists(atPath: fileURL.path(percentEncoded: false))
        guard !fileExists else {
            print("File already exists at \(fileURL.path(percentEncoded: false)), skipping")
            return
        }

        try? fileManager.createDirectory(at: folderURL, withIntermediateDirectories: true)

        guard let compressed = try? ZLib.compress(content, level: .bestSpeed) else { return }

        FileManager().createFile(atPath: fileURL.absoluteString, contents: compressed)
    }
}
