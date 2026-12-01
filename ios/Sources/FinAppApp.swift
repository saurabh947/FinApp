import SwiftUI
#if LAB
import Contacts
#endif

@main
struct FinAppApp: App {
    @StateObject private var transactions = TransactionStore()
    @StateObject private var settings = SettingsStore()
#if LAB

    /// FinApp Lab launch behavior, before any UI:
    /// - `-crash <name>` runs that Crash Lab case (the same code as the Lab buttons).
    ///   "control" logs a handled error and the app carries on.
    /// - asks for Contacts access, so a fresh install starts on the system alert.
    init() {
        let args = CommandLine.arguments
        if let flag = args.firstIndex(of: "-crash"), args.indices.contains(flag + 1) {
            CrashLab.run(args[flag + 1])
        }
        CNContactStore().requestAccess(for: .contacts) { granted, _ in
            // Arrives on a background queue: log only, no UI state.
            AppLog.event("Contacts access granted=\(granted)")
        }
    }
#endif

    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(transactions)
                .environmentObject(settings)
                // Theme is driven by the in-app Settings choice, not the system.
                .preferredColorScheme(settings.theme == .dark ? .dark : .light)
        }
    }
}
