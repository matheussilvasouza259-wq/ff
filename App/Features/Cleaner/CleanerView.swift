import SwiftUI

struct CleanerView: View {
    @EnvironmentObject private var logger: SessionLogger
    @State private var lastResult: String = "Nenhum item limpo nesta sessão."

    var body: some View {
        NavigationStack {
            Form {
                Section("Limpeza de Temporários") {
                    Text("Remove caches temporários gerados pelo workspace local do app.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Button("Limpar Cache Temporário", role: .destructive) {
                        let tmp = FileManager.default.temporaryDirectory
                        let items = (try? FileManager.default.contentsOfDirectory(at: tmp, includingPropertiesForKeys: nil)) ?? []
                        var count = 0
                        for item in items {
                            if (try? FileManager.default.removeItem(at: item)) != nil {
                                count += 1
                            }
                        }
                        lastResult = "\(count) item(ns) removidos de tmp/."
                        logger.log(lastResult)
                    }
                }

                Section("Resultado") {
                    Text(lastResult)
                        .font(.footnote)
                }
            }
            .navigationTitle("Limpeza")
        }
    }
}
