import SwiftUI
import UIKit
import UniformTypeIdentifiers

struct DashboardView: View {
    @EnvironmentObject private var pairing: PairingManager
    @EnvironmentObject private var tunnel: TunnelManager
    @EnvironmentObject private var logger: SessionLogger

    @State private var showPairingPicker = false

    var body: some View {
        NavigationStack {
            List {
                Section("Dispositivo e Sistema") {
                    LabeledContent("Versão do iOS", value: UIDevice.current.systemVersion)
                    LabeledContent("Modelo", value: UIDevice.current.model)
                    LabeledContent("Bridge Rust", value: pairing.isBridgeReady ? "Pronto" : "Aguardando Pairing")
                }

                Section("Pairing & Túnel Loopback") {
                    LabeledContent("Arquivo Pairing", value: pairing.pairingURL != nil ? "Importado" : "Nenhum")
                    Button("Importar pairing.plist") {
                        showPairingPicker = true
                    }
                    if pairing.pairingURL != nil {
                        Button("Remover Pairing", role: .destructive) {
                            pairing.resetPairing()
                        }
                    }

                    LabeledContent("PacketTunnel", value: tunnel.statusText)
                    Button(tunnel.isConnected ? "Parar Túnel" : "Iniciar Túnel") {
                        tunnel.toggleTunnel()
                    }
                }

                Section("Logs Recentes") {
                    if logger.entries.isEmpty {
                        Text("Nenhum evento registrado.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(logger.entries.suffix(10)) { entry in
                            Text(entry.message)
                                .font(.caption.monospaced())
                        }
                    }
                }
            }
            .navigationTitle("EXTERNAL IOS")
            .onAppear { tunnel.loadPreferences() }
            .fileImporter(
                isPresented: $showPairingPicker,
                allowedContentTypes: [.propertyList, .data]
            ) { result in
                if case .success(let url) = result {
                    try? pairing.importPairing(from: url)
                }
            }
        }
    }
}
