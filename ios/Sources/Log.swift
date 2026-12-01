import Foundation
import os

/// App-level unified logging. Info level; subsystem is the bundle id so logs are
/// easy to filter (e.g. `log stream --level info --predicate 'subsystem == "com.finapp.ios"'`).
/// FinApp logs as `com.finapp.ios` and FinApp Lab as `com.finapp.lab`.
enum AppLog {
    static let log = Logger(subsystem: Bundle.main.bundleIdentifier ?? "com.finapp.ios", category: "app")

    /// Logs a screen visit, e.g. "Screen visited: Settings".
    static func screen(_ name: String) {
        log.info("Screen visited: \(name, privacy: .public)")
    }

    /// Logs an app event, e.g. a transaction being added.
    static func event(_ message: String) {
        log.info("\(message, privacy: .public)")
    }

    /// Logs an error-level message, e.g. the Lab's handled-error control.
    static func error(_ message: String) {
        log.error("\(message, privacy: .public)")
    }
}
