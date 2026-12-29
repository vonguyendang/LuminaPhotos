import SwiftUI

struct MainWindowView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var uploadManager: UploadManager
    @State private var isDropTargeted = false
    @State private var showSettings = false
    @State private var showAccounts = false
    @Environment(\.openWindow) private var openWindow
    
    var body: some View {
        VStack(spacing: 0) {
            headerView
                .background(Color(nsColor: .windowBackgroundColor))
            
            Divider()
            
            ScrollView {
                VStack(spacing: 16) {
                    DropZoneView(isDropTargeted: $isDropTargeted) { urls in
                        uploadManager.addFiles(urls: urls, appState: appState)
                    }
                    
                    uploadModeToggle
                        .padding(.horizontal, 4)
                    
                    albumInputView
                        .padding(.horizontal, 4)
                    
                    if let albumMsg = uploadManager.albumStatusMessage {
                        HStack {
                            Text(albumMsg)
                                .font(.caption)
                                .foregroundStyle(albumMsg.hasPrefix("Album error:") ? .red : .secondary)
                            if albumMsg.hasPrefix("Album error:") {
                                Button("Retry Album") {
                                    uploadManager.retryAlbum(appState: appState)
                                }
                                .font(.caption)
                                .buttonStyle(.link)
                            } else if let albumKey = uploadManager.lastAlbumKey,
                                      let url = URL(string: "https://photos.google.com/album/\(albumKey)") {
                                Button("Open") {
                                    NSWorkspace.shared.open(url)
                                }
                                .font(.caption)
                                .buttonStyle(.link)
                            }
                        }
                        .padding(.horizontal, 4)
                    }
                    
                    if !uploadManager.uploads.isEmpty {
                        Divider()
                        
                        UploadQueueView()
                            .environmentObject(uploadManager)
                    }
                }
                .padding(16)
            }
            
            Divider()
            
            footerView
                .background(Color(nsColor: .windowBackgroundColor))
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }
    
    
    private var headerView: some View {
        HStack {
            Text("LuminaPhotos")
                .font(.headline)
            
            Spacer()
            
            HStack(spacing: 12) {
                SettingsLink {
                    Image(systemName: "gearshape")
                        .font(.system(size: 14))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
                
                Button {
                    showAccounts.toggle()
                } label: {
                    Image(systemName: "person.circle")
                        .font(.system(size: 14))
                        .foregroundStyle(appState.selectedAccountEmail != nil ? .primary : .secondary)
                }
                .buttonStyle(.plain)
                .popover(isPresented: $showAccounts) {
                    AccountsView()
                        .environmentObject(appState)
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    
    private var uploadModeToggle: some View {
        HStack {
            Text("Copy")
                .font(.subheadline)
                .foregroundStyle(appState.deleteAfterUpload ? .secondary : .primary)
            
            Toggle("", isOn: $appState.deleteAfterUpload)
                .toggleStyle(.switch)
                .labelsHidden()
                .controlSize(.small)
            
            Text("Move")
                .font(.subheadline)
                .foregroundStyle(appState.deleteAfterUpload ? .primary : .secondary)
            
            Spacer()
            
            if appState.deleteAfterUpload {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle.fill")
                    Text("Deletes originals")
                }
                .font(.caption.weight(.semibold))
                .foregroundStyle(.red)
            }
        }
    }
    
    private var albumInputView: some View {
        VStack(alignment: .leading, spacing: 6) {
            Picker("", selection: $uploadManager.useExistingAlbum) {
                Text("New Album").tag(false)
                Text("Existing Album").tag(true)
            }
            .pickerStyle(.segmented)
            .controlSize(.small)
            
            HStack(spacing: 6) {
                Image(systemName: "rectangle.stack.badge.plus")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
                TextField(
                    uploadManager.useExistingAlbum ? "Album ID or URL (optional)" : "Album name (optional)",
                    text: $uploadManager.targetAlbumName
                )
                .textFieldStyle(.roundedBorder)
                .controlSize(.small)
                if uploadManager.useExistingAlbum {
                    let saved = appState.savedAlbums(for: appState.selectedAccountEmail)
                    if !saved.isEmpty {
                        Menu {
                            ForEach(saved) { album in
                                Button(album.name == album.albumKey ? "ID: \(album.albumKey.prefix(14))…" : "\(album.name) (\(album.albumKey.prefix(6))…)") {
                                    uploadManager.targetAlbumName = album.albumKey
                                    if album.name != album.albumKey {
                                        uploadManager.existingAlbumLabel = album.name
                                    }
                                }
                            }
                            Divider()
                            Button("Clear Saved Albums", role: .destructive) {
                                appState.clearSavedAlbums(for: appState.selectedAccountEmail)
                            }
                        } label: {
                            Image(systemName: "clock.arrow.circlepath")
                                .foregroundStyle(.secondary)
                        }
                        .menuStyle(.borderlessButton)
                        .fixedSize()
                        .help("Select a saved album for this account")
                    }
                }
                if !uploadManager.targetAlbumName.isEmpty {
                    Button {
                        uploadManager.targetAlbumName = ""
                        uploadManager.existingAlbumLabel = ""
                        uploadManager.albumStatusMessage = nil
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
            if uploadManager.useExistingAlbum {
                TextField("Album label (optional, for saved list)", text: $uploadManager.existingAlbumLabel)
                    .textFieldStyle(.roundedBorder)
                    .controlSize(.small)
                    .padding(.leading, 24)
            }
        }
    }
    
    
    private var footerView: some View {
        HStack {
            if let email = appState.selectedAccountEmail {
                Text(email)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            } else {
                Button("Add Account") {
                    openWindow(id: "onboarding")
                }
                .font(.subheadline)
            }
            
            Spacer()
            
            Button {
                NSApplication.shared.terminate(nil)
            } label: {
                Text("Quit")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}


struct SettingsPopoverView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick Settings")
                .font(.headline)
            
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Concurrent Uploads")
                    Spacer()
                    Stepper("\(appState.uploadThreads)", value: $appState.uploadThreads, in: 1...10)
                        .labelsHidden()
                    Text("\(appState.uploadThreads)")
                        .monospacedDigit()
                        .frame(width: 20)
                }
                
                Toggle("Include Subfolders", isOn: $appState.recursiveScan)
                Toggle("Skip Duplicate Check", isOn: $appState.forceUpload)
            }
            
            Divider()
            
            Button("All Settings...") {
                NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
            }
        }
        .padding()
        .frame(width: 280)
    }
}
