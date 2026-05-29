// The Swift Programming Language
// https://docs.swift.org/swift-book
//
// Swift Argument Parser
// https://swiftpackageindex.com/apple/swift-argument-parser/documentation

import ArgumentParser

@main
struct BuildingGit: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "jit",
        subcommands: [CommitCommand.self, InitCommand.self]
    )

    mutating func run() throws {
    }
}
