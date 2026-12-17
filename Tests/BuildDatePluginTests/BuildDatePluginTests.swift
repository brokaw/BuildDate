import Foundation
import Testing

@Test
func compileDateIsGeneratedWithCurrentBuildTime() {
    let date: Date = BuildDate.date
    let elapsed = abs(Date().timeIntervalSince(date))
    #expect(elapsed < 300)
}
