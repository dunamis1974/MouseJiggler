import CoreGraphics

enum JiggleMath {
    static func target(origin: CGPoint, distance: Double, bounds: CGRect) -> CGPoint {
        var dx = distance
        if origin.x + dx >= bounds.maxX { dx = -dx }
        return CGPoint(
            x: min(max(origin.x + dx, bounds.minX), bounds.maxX - 1),
            y: origin.y
        )
    }
}
