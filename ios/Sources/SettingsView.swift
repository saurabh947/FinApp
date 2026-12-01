import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: SettingsStore

    var body: some View {
        let p = Palette.of(settings.theme)
        ZStack {
            p.background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 16) {
                    settingCard(p, title: "Currency",
                                subtitle: "Used across the dashboard for income and expenses") {
                        Picker("", selection: $settings.currency) {
                            ForEach(Currency.allCases) { c in
                                Text("\(c.label)  \(c.symbol)").tag(c)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    settingCard(p, title: "Theme",
                                subtitle: "Light uses a white background, dark uses a dark grey background") {
                        Picker("", selection: $settings.theme) {
                            ForEach(ThemeMode.allCases) { t in
                                Text(t.label).tag(t)
                            }
                        }
                        .pickerStyle(.segmented)
                    }
#if LAB

                    labRow(p)
#endif
                }
                .padding(16)
            }
        }
        .navigationTitle("Settings")
        .navigationBarTitleDisplayMode(.inline)
        .finappNavBar(p)
        .onAppear { AppLog.screen("Settings") }
    }

    private func settingCard<Content: View>(_ p: Palette, title: String, subtitle: String,
                                            @ViewBuilder _ content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline).fontWeight(.semibold).foregroundColor(p.onSurface)
                Text(subtitle).font(.caption).foregroundColor(p.onSurfaceVariant)
            }
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 16).fill(p.surface))
    }
#if LAB

    /// FinApp Lab only: opens the Lab screen. Styled like the setting cards above.
    private func labRow(_ p: Palette) -> some View {
        NavigationLink(value: Route.lab) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Lab").font(.headline).fontWeight(.semibold).foregroundColor(p.onSurface)
                    Text("Crash Lab and exits for QA runs").font(.caption).foregroundColor(p.onSurfaceVariant)
                }
                Spacer(minLength: 8)
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(p.onSurfaceVariant)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 16).fill(p.surface))
            .contentShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
#endif
}
