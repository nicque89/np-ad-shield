import SwiftUI

struct ContentView: View {
    @State private var blockerEnabled = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("NP AD SHIELD")
                            .font(.largeTitle.bold())
                        Text("Ad protection for a cleaner browsing experience.")
                            .foregroundStyle(.secondary)
                    }

                    GroupBox {
                        Toggle("Safari Content Blocker", isOn: $blockerEnabled)
                            .disabled(true)
                        Text("To activate blocking, enable NP AD SHIELD in iPhone Settings → Safari → Extensions → Content Blockers.")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                            .padding(.top, 8)
                    } label: {
                        Label("Protection", systemImage: "shield.lefthalf.filled")
                    }

                    GroupBox {
                        Label("Safari filtering", systemImage: "safari")
                            .font(.headline)
                        Text("The first version provides a Safari content-blocker extension. It does not control advertisements inside other apps or games.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(.top, 6)
                    } label: {
                        Text("What this version can do")
                    }

                    GroupBox {
                        Label("In-game ads", systemImage: "gamecontroller")
                            .font(.headline)
                        Text("iOS does not let an ordinary app press Skip or X in another app, shorten an ad video, or bypass a rewarded-ad timer. Blocking ad domains may also stop a game from loading ads or granting rewards.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .padding(.top, 6)
                    } label: {
                        Text("Important limitation")
                    }

                    Text("NP AD SHIELD • V1.0 starter")
                        .font(.caption)
                        .foregroundStyle(.tertiary)
                        .frame(maxWidth: .infinity)
                }
                .padding()
            }
            .navigationTitle("Dashboard")
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(.pink)
    }
}

#Preview {
    ContentView()
}
