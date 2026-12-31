import SwiftUI

@main
struct ExternalIOSApp: App {
    @StateObject private var logger = SessionLogger.shared
    @StateObject private var pairing = PairingManager()
    @StateObject private var tunnel = TunnelManager()

    var body: some Scene {
        WindowGroup {
            TabView {
                DashboardView()
                    .tabItem { Label("Painel", systemImage: "gauge.medium") }

                ContainerBrowserView()
                    .tabItem { Label("Arquivos", systemImage: "folder.fill") }

                PatchWorkspaceView()
                    .tabItem { Label("Patches", systemImage: "shippingbox.fill") }

                CleanerView()
                    .tabItem { Label("Limpeza", systemImage: "sparkles") }

                SettingsView()
                    .tabItem { Label("Ajustes", systemImage: "gearshape.fill") }
            }
            .environmentObject(logger)
            .environmentObject(pairing)
            .environmentObject(tunnel)
            .preferredColorScheme(.dark)
        }
    }
}
