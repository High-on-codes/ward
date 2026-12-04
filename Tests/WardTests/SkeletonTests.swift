import XCTest
@testable import WardCore
@testable import WardReport

final class SkeletonTests: XCTestCase {
    func testVersionIsSemantic() {
        let parts = WardVersion.current.split(separator: ".")
        XCTAssertEqual(parts.count, 3)
        XCTAssertTrue(parts.allSatisfy { Int($0) != nil })
    }

    func testAllReportFormatsListed() {
        XCTAssertEqual(ReportFormat.allCases.map(\.rawValue), ["text", "json", "sarif", "markdown"])
    }
}
