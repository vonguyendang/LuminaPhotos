import SwiftUI

struct UploadQueueView: View {
    @EnvironmentObject var uploadManager: UploadManager
    @EnvironmentObject var appState: AppState
    
    private var hasFailedUploads: Bool {
        uploadManager.uploads.contains { $0.status == .error }
    }
    
    private var hasCompletedUploads: Bool {
        uploadManager.uploads.contains { $0.status == .completed }
    }
    
    private var completedCount: Int {
        uploadManager.uploads.filter { $0.status == .completed }.count
    }
    
    private var overallProgress: Double {
        guard !uploadManager.uploads.isEmpty else { return 0 }
        let total = uploadManager.uploads.reduce(0.0) { sum, item in
            switch item.status {
            case .completed: return sum + 1.0
            case .uploading: return sum + item.progress
            default: return sum
            }
        }
        return total / Double(uploadManager.uploads.count)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("Uploads")
                    .font(.subheadline.weight(.medium))
                
                if !uploadManager.uploads.isEmpty {
                    Text("(\(completedCount)/\(uploadManager.uploads.count) • \(Int(overallProgress * 100))%)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                Spacer()
                
                if uploadManager.isUploading || uploadManager.isPaused {
                    Button {
                        if uploadManager.isPaused {
                            uploadManager.resumeAll(appState: appState)
                        } else {
                            uploadManager.pauseAll()
                        }
                    } label: {
                        Image(systemName: uploadManager.isPaused ? "play.fill" : "pause.fill")
                            .font(.caption)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(uploadManager.isPaused ? .blue : .secondary)
                }
                
                if hasFailedUploads {
                    Button {
                        uploadManager.retryAllFailed(appState: appState)
                    } label: {
                        Image(systemName: "arrow.clockwise")
                            .font(.caption)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.blue)
                    .help("Retry all failed uploads")
                }
                
                if hasCompletedUploads {
                    Button {
                        uploadManager.clearCompleted()
                    } label: {
                        Image(systemName: "checkmark.circle.badge.xmark")
                            .font(.caption)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.secondary)
                    .help("Clear completed uploads")
                }
                
                Button {
                    uploadManager.cancelAll()
                } label: {
                    Image(systemName: "xmark")
                        .font(.caption)
                }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
            
            if !uploadManager.uploads.isEmpty {
                ProgressView(value: overallProgress)
                    .progressViewStyle(.linear)
                    .padding(.horizontal)
                    .padding(.bottom, 6)
            }
            
            ScrollView {
                LazyVStack(spacing: 2) {
                    ForEach(Array(uploadManager.uploads.enumerated()), id: \.element.id) { index, upload in
                        if index == 0 || upload.albumName != uploadManager.uploads[index - 1].albumName {
                            HStack(spacing: 4) {
                                Image(systemName: upload.albumName == nil ? "photo.on.rectangle" : "rectangle.stack")
                                    .font(.caption2)
                                Text(upload.albumName ?? "Library (No Album)")
                                    .font(.caption2.weight(.semibold))
                                    .lineLimit(1)
                                Spacer()
                            }
                            .foregroundStyle(.secondary)
                            .padding(.horizontal)
                            .padding(.top, index == 0 ? 2 : 8)
                            .padding(.bottom, 2)
                        }
                        UploadItemRow(upload: upload)
                    }
                }
            }
            .frame(minHeight: 120, maxHeight: .infinity)
        }
    }
}

struct UploadItemRow: View {
    let upload: UploadItem
    @EnvironmentObject var uploadManager: UploadManager
    @EnvironmentObject var appState: AppState
    @State private var isHovered = false
    
    var body: some View {
        HStack(spacing: 10) {
            statusIcon
                .frame(width: 20)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(upload.fileName)
                    .font(.subheadline)
                    .lineLimit(1)
                
                Text(upload.statusText)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            if upload.status == .uploading {
                ProgressView(value: upload.progress)
                    .progressViewStyle(.linear)
                    .frame(width: 60)
            } else if upload.status == .completed {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else if upload.status == .duplicate {
                Button {
                    uploadManager.forceUploadDuplicate(id: upload.id, appState: appState)
                } label: {
                    Text("Upload Anyway")
                        .font(.caption2)
                }
                .buttonStyle(.bordered)
                .controlSize(.mini)
                
                Image(systemName: "doc.on.doc.fill")
                    .foregroundStyle(.orange)
            } else if upload.status == .error {
                Button {
                    uploadManager.retryUpload(id: upload.id, appState: appState)
                } label: {
                    Image(systemName: "arrow.clockwise")
                        .font(.caption)
                }
                .buttonStyle(.plain)
                .foregroundStyle(.blue)
                
                Image(systemName: "exclamationmark.circle.fill")
                    .foregroundStyle(.red)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 6)
        .background(isHovered ? Color.primary.opacity(0.05) : Color.clear)
        .onHover { hovering in
            isHovered = hovering
        }
    }
    
    @ViewBuilder
    private var statusIcon: some View {
        switch upload.status {
        case .queued:
            Image(systemName: "circle")
                .foregroundStyle(.secondary)
        case .hashing:
            ProgressView()
                .scaleEffect(0.6)
        case .checking:
            Image(systemName: "magnifyingglass")
                .foregroundStyle(.blue)
                .symbolEffect(.pulse)
        case .uploading:
            Image(systemName: "arrow.up.circle.fill")
                .foregroundStyle(.blue)
                .symbolEffect(.pulse)
        case .finalizing:
            Image(systemName: "checkmark.circle")
                .foregroundStyle(.orange)
                .symbolEffect(.pulse)
        case .completed:
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.green)
        case .duplicate:
            Image(systemName: "doc.on.doc.fill")
                .foregroundStyle(.orange)
        case .error:
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.red)
        case .cancelled:
            Image(systemName: "xmark.circle")
                .foregroundStyle(.secondary)
        }
    }
}
