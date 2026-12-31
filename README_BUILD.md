# EXTERNAL IOS (Projeto Xcode Reestruturado)

Estrutura limpa em SwiftUI + NetworkExtension (`PacketTunnel`) + `RustCore` (FFI C-ABI), com os recursos extraídos (`ff_normal_original`, `ff_max_original`, `BrandMark.png`, `AdBlock🚫.cer`).

## Como compilar no macOS
1. Instale `xcodegen` e `rustup` (`rustup target add aarch64-apple-ios`).
2. Compile a biblioteca Rust:
   ```bash
   cd RustCore
   cargo build --release --target aarch64-apple-ios
   ```
3. Gere o `.xcodeproj` e abra no Xcode:
   ```bash
   cd ..
   xcodegen generate
   open ExternalIOS.xcodeproj
   ```
4. Configure seu Apple Team / Signing em **Signing & Capabilities** para `ExternalIOS` e `PacketTunnelExtension` e compile para iOS 16.0+ (`arm64`).
