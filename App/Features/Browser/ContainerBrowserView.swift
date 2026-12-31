import SwiftUI

struct ContainerBrowserView: View {
    @EnvironmentObject private var logger: SessionLogger
    @State private var currentItems: [URL] = []
    @State private var currentDir: URL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]

    var body: some View {
        NavigationStack {
            List {
                if currentItems.isEmpty {
                    Text("Esta pasta está vazia.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(currentItems, id: \.self) { url in
                        HStack {
                            Image(systemName: isDirectory(url) ? "folder.fill" : "doc.fill")
                                .foregroundStyle(isDirectory(url) ? .blue : .secondary)
                            Text(url.lastPathComponent)
                                .lineLimit(1)
                            Spacer()
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if isDirectory(url) {
                                currentDir = url
                                refresh()
                            }
                        }
                    }
                    .onDelete(perform: deleteItems)
                }
            }
            .navigationTitle("Arquivos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Atualizar") { refresh() }
                }
            }
            .onAppear { refresh() }
        }
    }

    private func isDirectory(_ url: URL) -> Bool {
        (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) ?? false
    }

    private func refresh() {
        let items = (try? FileManager.default.contentsOfDirectory(
            at: currentDir,
            includingPropertiesForKeys: [.isDirectoryKey],
            options: [.skipsHiddenFiles]
        )) ?? []
        currentItems = items.sorted { $0.lastPathComponent.lowercased() < $1.lastPathComponent.lowercased() }
    }

    private func deleteItems(at offsets: IndexSet) {
        for idx in offsets {
            let target = currentItems[idx]
            try? FileManager.default.removeItem(at: target)
            logger.log("Removido: \(target.lastPathComponent)")
        }
        refresh()
    }
}
