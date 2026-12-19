#if canImport(Testing)
import Foundation
import Testing

@Test
func buildDateIsGeneratedWithCurrentBuildTime() {
    let date: Date = BuildDate.date
    let elapsed = Date.now.timeIntervalSince(date)
    #expect((0..<5).contains(elapsed))
}

@Test func buildDateIsSelfConsistent() throws {
    let buildDateString = BuildDate.rawValue

    let seconds: Int = try #require(Int(buildDateString))
    #expect(seconds == Int(BuildDate.timeIntervalSince1970))

    let interval: TimeInterval = try #require(TimeInterval(buildDateString))
    let date = Date(timeIntervalSince1970: interval)
    #expect(date == BuildDate.date)
}
#endif
