//
//  Author.swift
//  BuildingGit
//
//  Created by Tai Heng on 2026-01-06.
//

import Foundation

struct Author: CustomStringConvertible {
    let name: String
    let email: String
    let timestamp: Date

    var description: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "ZZZ"
        dateFormatter.timeZone = .current
        return "\(name) <\(email)> \(Int(timestamp.timeIntervalSince1970)) \(dateFormatter.string(from: timestamp))"
    }
}
