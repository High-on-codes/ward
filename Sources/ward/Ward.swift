import ArgumentParser
import WardCore
import WardSyntax

@main
struct Ward: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "ward",
        abstract: "A security linter for Swift and Xcode projects.",
        version: "\(WardVersion.current) (swift-syntax \(WardSyntax.swiftSyntaxVersion))"
    )

    func run() throws {
        print(Ward.helpMessage())
    }
}
