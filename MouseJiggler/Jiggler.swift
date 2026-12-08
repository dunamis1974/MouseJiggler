import AppKit
import ApplicationServices

@MainActor
final class Jiggler: ObservableObject {
    @Published var enabled: Bool {
        didSet {
            defaults.set(enabled, forKey: Keys.enabled)
            enabled ? start() : stop()
        }
    }
    @Published var interval: Double {
        didSet {
            defaults.set(interval, forKey: Keys.interval)
            if enabled { start() }
        }
    }
    @Published var distance: Double {
        didSet { defaults.set(distance, forKey: Keys.distance) }
    }
    @Published private(set) var isTrusted = AXIsProcessTrusted()

    private enum Keys {
        static let enabled = "enabled"
        static let interval = "interval"
        static let distance = "distance"
    }

    private let defaults = UserDefaults.standard
    private var timer: Timer?
    private var lastJiggle: Date?

    init() {
        enabled = defaults.object(forKey: Keys.enabled) as? Bool ?? false
        interval = defaults.object(forKey: Keys.interval) as? Double ?? 60
        distance = defaults.object(forKey: Keys.distance) as? Double ?? 10
        if enabled { start() }
    }

    private func start() {
        stop()
        requestTrustIfNeeded()
        let t = Timer(timeInterval: interval, repeats: true) { [weak self] _ in
            MainActor.assumeIsolated { self?.tick() }
        }
        t.tolerance = interval * 0.1
        RunLoop.main.add(t, forMode: .common)
        timer = t
    }

    private func stop() {
        timer?.invalidate()
        timer = nil
    }

    private func requestTrustIfNeeded() {
        isTrusted = AXIsProcessTrusted()
        if !isTrusted {
            let options = ["AXTrustedCheckOptionPrompt": true] as CFDictionary
            isTrusted = AXIsProcessTrustedWithOptions(options)
        }
    }

    private func tick() {
        isTrusted = AXIsProcessTrusted()
        guard isTrusted, userIdleSeconds() >= 5 else { return }
        jiggle()
    }

    private func userIdleSeconds() -> TimeInterval {
        let userTypes: [CGEventType] = [
            .leftMouseDown, .rightMouseDown, .keyDown, .scrollWheel,
            .leftMouseDragged, .rightMouseDragged,
        ]
        let allTypes = userTypes + [.mouseMoved]
        let idle = allTypes
            .map { CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: $0) }
            .min() ?? .infinity
        // Our own synthetic mouseMoved also resets the counter; if the most
        // recent event lines up with our last jiggle, judge by the other types.
        if let last = lastJiggle, abs(Date().timeIntervalSince(last) - idle) < 0.5 {
            return userTypes
                .map { CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: $0) }
                .min() ?? .infinity
        }
        return idle
    }

    private func jiggle() {
        guard let origin = CGEvent(source: nil)?.location else { return }
        var display: CGDirectDisplayID = 0
        var count: UInt32 = 0
        CGGetDisplaysWithPoint(origin, 1, &display, &count)
        let bounds = CGDisplayBounds(count > 0 ? display : CGMainDisplayID())
        postMove(to: JiggleMath.target(origin: origin, distance: distance, bounds: bounds))
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) { [weak self] in
            MainActor.assumeIsolated {
                self?.postMove(to: origin)
                self?.lastJiggle = Date()
            }
        }
    }

    private func postMove(to point: CGPoint) {
        CGEvent(
            mouseEventSource: nil,
            mouseType: .mouseMoved,
            mouseCursorPosition: point,
            mouseButton: .left
        )?.post(tap: .cghidEventTap)
    }
}
