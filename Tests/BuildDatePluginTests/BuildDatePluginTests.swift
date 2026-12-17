import Foundation
import Testing

@Test
func compileDateIsGeneratedWithCurrentBuildTime() {
    let date: Date = compileDate
    let elapsed = abs(Date().timeIntervalSince(date))
    #expect(elapsed < 300)
}
