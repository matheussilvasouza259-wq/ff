import SwiftUI

struct PatchWorkspaceView: View {
    @EnvironmentObject private var logger: SessionLogger
    @State private var selectedGame: Int = 0 // 0 = Free Fire Normal, 1 = Free Fire MAX
    @State private var statusMessage: String = "Selecione o jogo e gerencie os bundles UnityFS."

    private let games = ["Free Fire Normal", "Free Fire MAX"]

    var body: some View {
        NavigationStack {
            Form {
                Section("Jogo Alvo") {
                    Picker("Versão", selection: $selectedGame) {
                        ForEach(0..<games.count, id: \.self) { idx in
                            Text(games[idx]).tag(idx)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Bundles Originais (UnityFS 2018.4)") {
                    let bundleName = selectedGame == 0 ? "ff_normal_original" : "ff_max_original"
                    LabeledContent("Bundle de Referência", value: bundleName)
                    Button("Verificar Bundle Local") {
                        if let url = Bundle.main.url(forResource: bundleName, withExtension: nil, subdirectory: "Bundles")
                            ?? Bundle.main.url(forResource: bundleName, withExtension: nil) {
                            let size = (try? url.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
                            statusMessage = "Bundle OK: \(bundleName) (\(size) bytes)"
                        } else {
                            statusMessage = "Bundle não encontrado no pacote."
                        }
                        logger.log(statusMessage)
                    }
                }

                Section("Status") {
                    Text(statusMessage)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Patches")
        }
    }
}
