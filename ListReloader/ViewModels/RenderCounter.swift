import Foundation

/// A thread-safe counter that doesn't trigger SwiftUI re-renders
/// Used to track row body evaluations without causing infinite loops
final class RenderCounter {
    private let lock = NSLock()
    private var _count: Int = 0
    
    var count: Int {
        lock.lock()
        defer { lock.unlock() }
        return _count
    }
    
    func increment() {
        lock.lock()
        _count += 1
        lock.unlock()
    }
    
    func reset() {
        lock.lock()
        _count = 0
        lock.unlock()
    }
}

