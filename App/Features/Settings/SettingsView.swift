import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var logger: SessionLogger

    var body: some View {
        NavigationStack {
            Form {
                Section("Sobre") {
                    LabeledContent("Aplicativo", value: "EXTERNAL IOS (Reconstruído)")
                    LabeledContent("Versão", value: "1.0.2")
                    LabeledContent("iOS Mínimo", value: "16.0 (ARM64)")
                }

                Section("Logs da Sessão") {
                    Button("Limpar Logs", role: .destructive) {
                        logger.clear()
                    }
                    ForEach(logger.entries.reversed()) { entry in
                        Text(entry.message)
                            .font(.caption.monospaced())
                    }
                }
            }
            .navigationTitle("Ajustes")
        }
    }
}
