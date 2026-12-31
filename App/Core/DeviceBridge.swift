import Foundation

enum DeviceBridge {
    static func initialize(pairingPath: String) -> Bool {
        pairingPath.withCString { ptr in
            ext_bridge_init(ptr)
        }
    }

    static var isReady: Bool {
        ext_bridge_is_ready()
    }

    static func shutdown() {
        ext_bridge_shutdown()
    }
}
