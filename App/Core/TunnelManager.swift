import Foundation
import NetworkExtension
import Combine

@MainActor
final class TunnelManager: ObservableObject {
    @Published private(set) var statusText: String = "Desconectado"
    @Published private(set) var isConnected: Bool = false

    private var manager: NETunnelProviderManager?

    func loadPreferences() {
        NETunnelProviderManager.loadAllFromPreferences { [weak self] managers, error in
            Task { @MainActor in
                if let error {
                    SessionLogger.shared.log("Erro VPN: \(error.localizedDescription)")
                    return
                }
                self?.manager = managers?.first
                self?.updateStatus()
            }
        }
    }

    func toggleTunnel() {
        if let manager {
            if manager.connection.status == .connected || manager.connection.status == .connecting {
                manager.connection.stopVPNTunnel()
                SessionLogger.shared.log("PacketTunnel parado.")
            } else {
                do {
                    try manager.connection.startVPNTunnel()
                    SessionLogger.shared.log("PacketTunnel iniciado.")
                } catch {
                    SessionLogger.shared.log("Falha ao iniciar VPN: \(error.localizedDescription)")
                }
            }
            updateStatus()
            return
        }

        let newManager = NETunnelProviderManager()
        let proto = NETunnelProviderProtocol()
        proto.providerBundleIdentifier = "com.externalios.app.packettunnel"
        proto.serverAddress = "10.7.0.1"
        newManager.protocolConfiguration = proto
        newManager.localizedDescription = "EXTERNAL IOS Loopback"
        newManager.isEnabled = true

        newManager.saveToPreferences { [weak self] error in
            Task { @MainActor in
                if let error {
                    SessionLogger.shared.log("Erro ao salvar perfil VPN: \(error.localizedDescription)")
                    return
                }
                self?.manager = newManager
                self?.loadPreferences()
            }
        }
    }

    private func updateStatus() {
        guard let status = manager?.connection.status else {
            statusText = "Não configurado"
            isConnected = false
            return
        }
        switch status {
        case .connected:
            statusText = "Conectado"
            isConnected = true
        case .connecting:
            statusText = "Conectando..."
            isConnected = false
        case .disconnecting:
            statusText = "Desconectando..."
            isConnected = false
        default:
            statusText = "Desconectado"
            isConnected = false
        }
    }
}
