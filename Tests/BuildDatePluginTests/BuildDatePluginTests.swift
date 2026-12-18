import Foundation
import Testing

@Test
func compileDateIsGeneratedWithCurrentBuildTime() {
    let date: Date = BuildDate.date
    let elapsed = Date.now.timeIntervalSince(date).magnitude
    #expect(elapsed < 5)
}

@Test func compileDateIsSelfConsistent() throws {
    let buildDateString = BuildDate.rawValue

    let interval: Int = try #require(Int(buildDateString))
    #expect(interval == Int(BuildDate.timeIntervalSince1970))

    let date = try Date(timeIntervalSince1970: #require(TimeInterval(buildDateString)))
    #expect(date == BuildDate.date)
}
