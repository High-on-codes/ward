import SwiftSyntax
import WardCore

/// Thin wrapper around swift-syntax. All direct swift-syntax use lives in this
/// module so that API changes between swift-syntax releases touch one place.
public enum WardSyntax {
    /// The swift-syntax release this build was compiled against.
    public static let swiftSyntaxVersion = "604.0"
}
