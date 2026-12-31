import Foundation
import Combine

@MainActor
final class PairingManager: ObservableObject {
    @Published private(set) var pairingURL: URL?
    @Published private(set) var isBridgeReady: Bool = false

    private var savedPairingPath: URL {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent("pairing.plist")
    }

    init() {
        if FileManager.default.fileExists(atPath: savedPairingPath.path) {
            pairingURL = savedPairingPath
            isBridgeReady = DeviceBridge.initialize(pairingPath: savedPairingPath.path)
        }
    }

    func importPairing(from sourceURL: URL) throws {
        let accessed = sourceURL.startAccessingSecurityScopedResource()
        defer { if accessed { sourceURL.stopAccessingSecurityScopedResource() } }

        let data = try Data(contentsOf: sourceURL)
        try data.write(to: savedPairingPath, options: .atomic)
        pairingURL = savedPairingPath
        isBridgeReady = DeviceBridge.initialize(pairingPath: savedPairingPath.path)
        SessionLogger.shared.log("Pairing importado: \(savedPairingPath.lastPathComponent) (ready=\(isBridgeReady))")
    }

    func resetPairing() {
        try? FileManager.default.removeItem(at: savedPairingPath)
        pairingURL = nil
        DeviceBridge.shutdown()
        isBridgeReady = false
        SessionLogger.shared.log("Pairing removido.")
    }
}
