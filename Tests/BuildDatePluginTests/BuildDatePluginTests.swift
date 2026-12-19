#if canImport(Testing)
import Foundation
import Testing

@Test func buildDateIsGeneratedWithCurrentBuildTime() {
    let elapsed = Date.now.timeIntervalSince(BuildDate.date)
    #expect((0..<5).contains(elapsed))
}

@Test func buildDateIsSelfConsistent() throws {
    let expectedInt = Int(BuildDate.timeIntervalSince1970)
    #expect(BuildDate.rawValue == expectedInt)

    let expectedDate = Date(timeIntervalSince1970: BuildDate.timeIntervalSince1970)
    #expect(BuildDate.date == expectedDate)
}
#endif
