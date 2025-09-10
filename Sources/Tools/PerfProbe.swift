import Foundation
public struct PerfProbe {
    public static func measure<T>(_ label: String, _ work: () throws -> T) rethrows -> T {
        let start = Date()
        let r = try work()
        let end = Date()
        print("[Perf] \(label): \(end.timeIntervalSince(start))s")
        return r
    }
}
