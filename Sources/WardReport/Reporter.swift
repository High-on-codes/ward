import WardCore

/// Output formats Ward can write. Reporters are added in later milestones.
public enum ReportFormat: String, CaseIterable, Sendable {
    case text, json, sarif, markdown
}
