import XCTest
@testable import Hello

final class GreetingTests: XCTestCase {
    func testNoTaps() {
        XCTAssertEqual(Greeting.text(taps: 0), "No taps yet")
    }

    func testPlural() {
        XCTAssertEqual(Greeting.text(taps: 1), "Tapped 1 time")
        XCTAssertEqual(Greeting.text(taps: 2), "Tapped 2 times")
    }
}
