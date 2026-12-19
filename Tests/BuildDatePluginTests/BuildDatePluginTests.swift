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
    let rawValue: Int = BuildDate.rawValue

    #expect(rawValue == Int(BuildDate.timeIntervalSince1970))

    let interval = TimeInterval(rawValue)
    let date = Date(timeIntervalSince1970: interval)
    #expect(date == BuildDate.date)
}
#endif
