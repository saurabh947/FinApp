#if LAB
import SafariServices
import SwiftUI
import UIKit

/// FinApp Lab only: the Crash Lab (C3, C12) and ways to leave the app (C5).
/// Reached from the "Lab" row at the bottom of Settings.
struct LabView: View {
    @EnvironmentObject var settings: SettingsStore
    @State private var handled = false
    @State private var showBrowser = false

    private let exampleURL = URL(string: "https://example.com")!

    var body: some View {
        let p = Palette.of(settings.theme)
        List {
            Section {
                ForEach(CrashLab.Kind.allCases) { kind in
                    Button {
                        CrashLab.run(kind.rawValue)
                        if kind == .control { handled = true }
                    } label: {
                        row(p, kind.title, symbol: kind.symbol,
                            tint: kind == .control ? p.income : p.expense,
                            status: kind == .control && handled ? "Handled" : nil)
                    }
                    .listRowBackground(p.surface)
                }
            } header: {
                sectionHeader(p, "Crash Lab")
            }

            Section {
                Link(destination: exampleURL) {
                    row(p, "Open example.com in Safari", symbol: "safari", tint: p.onSurfaceVariant)
                }
                .listRowBackground(p.surface)

                Button { showBrowser = true } label: {
                    row(p, "In-app browser", symbol: "globe", tint: p.onSurfaceVariant)
                }
                .listRowBackground(p.surface)

                ShareLink(item: exampleURL) {
                    row(p, "Share", symbol: "square.and.arrow.up", tint: p.onSurfaceVariant)
                }
                .listRowBackground(p.surface)

                Button {
                    UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
                } label: {
                    row(p, "Open Settings", symbol: "gearshape", tint: p.onSurfaceVariant)
                }
                .listRowBackground(p.surface)
            } header: {
                sectionHeader(p, "Exits")
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(p.background.ignoresSafeArea())
        .navigationTitle("Lab")
        .navigationBarTitleDisplayMode(.inline)
        .finappNavBar(p)
        .sheet(isPresented: $showBrowser) {
            SafariSheet(url: exampleURL, isPresented: $showBrowser)
                .ignoresSafeArea()
        }
        .onAppear { AppLog.screen("Lab") }
    }

    /// Icon + title, plus an optional status on the right (the control row's "Handled").
    private func row(_ p: Palette, _ title: String, symbol: String, tint: Color,
                     status: String? = nil) -> some View {
        HStack(spacing: 12) {
            Label {
                Text(title).foregroundColor(p.onSurface)
            } icon: {
                Image(systemName: symbol).foregroundColor(tint)
            }
            Spacer(minLength: 8)
            if let status {
                Text(status).font(.subheadline).fontWeight(.semibold).foregroundColor(p.income)
            }
        }
        .contentShape(Rectangle())
    }

    private func sectionHeader(_ p: Palette, _ title: String) -> some View {
        Text(title)
            .font(.subheadline).fontWeight(.semibold)
            .foregroundColor(p.onSurfaceVariant)
            .textCase(nil)
    }
}

/// The Crash Lab cases, shared by the Lab buttons and the `-crash <name>` launch argument
/// (see FinAppApp), so both run exactly the same code. Each crash logs one line, then
/// crashes; "control" logs a handled error and returns.
enum CrashLab {
    /// One case per Crash Lab row, in screen order. The raw value is the `-crash` name.
    enum Kind: String, CaseIterable, Identifiable {
        case exception, fatal, unwrap, index, memory, stack, control

        var id: String { rawValue }

        var title: String {
            switch self {
            case .exception: return "Uncaught exception"
            case .fatal: return "Fatal error"
            case .unwrap: return "Force-unwrap nil"
            case .index: return "Index out of range"
            case .memory: return "Bad memory access"
            case .stack: return "Stack overflow"
            case .control: return "Handled error (no crash)"
            }
        }

        var symbol: String {
            switch self {
            case .exception: return "exclamationmark.triangle.fill"
            case .fatal: return "xmark.octagon.fill"
            case .unwrap: return "questionmark.circle.fill"
            case .index: return "list.number"
            case .memory: return "memorychip"
            case .stack: return "square.stack.3d.up.fill"
            case .control: return "checkmark.shield.fill"
            }
        }
    }

    /// Runs the named case. An unknown name logs a line and returns.
    static func run(_ name: String) {
        guard let kind = Kind(rawValue: name) else {
            AppLog.event("Crash Lab: unknown crash \"\(name)\", ignored")
            return
        }
        switch kind {
        case .exception:
            AppLog.event("Crash Lab: uncaught exception")
            NSException(name: .invalidArgumentException,
                        reason: "Crash Lab uncaught exception for qa-test@example.com",
                        userInfo: nil).raise()
        case .fatal:
            AppLog.event("Crash Lab: fatal error")
            fatalError("Crash Lab fatal error")
        case .unwrap:
            AppLog.event("Crash Lab: force-unwrap nil")
            let value: Int? = nil; print(value!)
        case .index:
            AppLog.event("Crash Lab: index out of range")
            let list = [1]; print(list[Int.random(in: 5...9)])
        case .memory:
            AppLog.event("Crash Lab: bad memory access")
            UnsafeMutablePointer<Int>(bitPattern: 0x10)!.pointee = 1
        case .stack:
            AppLog.event("Crash Lab: stack overflow")
            print(overflow(0))
        case .control:
            AppLog.error("Crash Lab control: handled error")
        }
    }

    /// Recurses until the stack runs out. `frame` is made before the recursive call and
    /// read after it, indexed by the call's result, so the call is never in tail position:
    /// the compiler can't turn the recursion into a loop or drop it, at -O or -Onone.
    /// `depth` never gets near Int.max; that base case only stops the compiler flagging
    /// the function as infinitely recursive.
    @inline(never)
    private static func overflow(_ depth: Int) -> Int {
        let frame = [depth, depth &+ 1]
        if depth == Int.max { return frame[0] }
        let below = overflow(depth &+ 1)
        return frame[below & 1] &+ 1
    }
}

/// SFSafariViewController shown in a sheet: a system web view inside the app.
private struct SafariSheet: UIViewControllerRepresentable {
    let url: URL
    @Binding var isPresented: Bool

    func makeUIViewController(context: Context) -> SFSafariViewController {
        let safari = SFSafariViewController(url: url)
        safari.delegate = context.coordinator
        return safari
    }

    func updateUIViewController(_ safari: SFSafariViewController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(isPresented: $isPresented) }

    /// Done closes the sheet through SwiftUI, so the row can open it again.
    final class Coordinator: NSObject, SFSafariViewControllerDelegate {
        private let isPresented: Binding<Bool>

        init(isPresented: Binding<Bool>) { self.isPresented = isPresented }

        func safariViewControllerDidFinish(_ controller: SFSafariViewController) {
            isPresented.wrappedValue = false
        }
    }
}
#endif
