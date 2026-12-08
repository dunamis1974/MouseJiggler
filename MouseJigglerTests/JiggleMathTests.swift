import CoreGraphics
import XCTest

final class JiggleMathTests: XCTestCase {
    private let main = CGRect(x: 0, y: 0, width: 1920, height: 1080)

    func testMovesRightInOpenSpace() {
        let p = JiggleMath.target(origin: CGPoint(x: 100, y: 200), distance: 10, bounds: main)
        XCTAssertEqual(p, CGPoint(x: 110, y: 200))
    }

    func testFlipsLeftAtRightEdge() {
        let p = JiggleMath.target(origin: CGPoint(x: 1915, y: 200), distance: 10, bounds: main)
        XCTAssertEqual(p, CGPoint(x: 1905, y: 200))
    }

    func testClampsAtLeftEdgeOnNarrowDisplay() {
        let narrow = CGRect(x: 0, y: 0, width: 8, height: 1080)
        let p = JiggleMath.target(origin: CGPoint(x: 5, y: 200), distance: 10, bounds: narrow)
        XCTAssertEqual(p, CGPoint(x: 0, y: 200))
    }

    func testStaysOnSecondDisplayToTheRight() {
        let second = CGRect(x: 1920, y: 0, width: 1920, height: 1080)
        let p = JiggleMath.target(origin: CGPoint(x: 2500, y: 200), distance: 10, bounds: second)
        XCTAssertEqual(p, CGPoint(x: 2510, y: 200))
    }

    func testStaysOnSecondDisplayToTheLeft() {
        let second = CGRect(x: -1920, y: 0, width: 1920, height: 1080)
        let p = JiggleMath.target(origin: CGPoint(x: -1000, y: 200), distance: 10, bounds: second)
        XCTAssertEqual(p, CGPoint(x: -990, y: 200))
    }
}
