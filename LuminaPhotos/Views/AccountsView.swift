import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct AccountsView: View {
    @EnvironmentObject var appState: AppState
    @State private var showAddAccount = false
    @State private var credentials: [Credential] = []
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Accounts")
                .font(.headline)
            
            if credentials.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "person.crop.circle.badge.plus")
                        .font(.title)
                        .foregroundStyle(.secondary)
                    Text("No accounts added")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
            } else {
                ForEach(credentials) { credential in
                    AccountRow(
                        credential: credential,
                        isSelected: credential.email == appState.selectedAccountEmail,
                        onSelect: {
                            appState.selectedAccountEmail = credential.email
                        },
                        onDelete: {
                            deleteCredential(credential)
                        }
                    )
                }
            }
            
            Divider()
            
            HStack {
                Button {
                    showAddAccount = true
                } label: {
                    Label("Add Account", systemImage: "plus.circle.fill")
                }
                .buttonStyle(.plain)
                .foregroundStyle(.blue)
                
                Spacer()
                
                Button {
                    importFromTokensFile()
                } label: {
                    Label("Import File...", systemImage: "doc.text")
                }
                .buttonStyle(.plain)
                .foregroundStyle(.secondary)
            }
            
            Text("Supports microg-accounts-*.json (MicroG RE → Accounts → Back up accounts) or gpmc_auth_tokens.txt")
                .font(.caption2)
                .foregroundStyle(.tertiary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .frame(width: 280)
        .sheet(isPresented: $showAddAccount) {
            AddCredentialSheet(onAdd: { credential in
                credentials.append(credential)
                appState.selectedAccountEmail = credential.email
                KeychainService.shared.saveCredential(credential)
            })
        }
        .onAppear {
            loadCredentials()
        }
    }
    
    private func loadCredentials() {
        credentials = KeychainService.shared.loadCredentials()
        if credentials.count == 1, appState.selectedAccountEmail == nil {
            appState.selectedAccountEmail = credentials.first?.email
        }
        if let selected = appState.selectedAccountEmail,
           !credentials.contains(where: { $0.email == selected }) {
            appState.selectedAccountEmail = credentials.first?.email
        }
    }
    
    private func deleteCredential(_ credential: Credential) {
        KeychainService.shared.deleteCredential(email: credential.email)
        credentials.removeAll { $0.id == credential.id }
        if appState.selectedAccountEmail == credential.email {
            appState.selectedAccountEmail = credentials.first?.email
        }
    }
    
    private func importFromTokensFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.plainText, .json]
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.message = "Select gpmc_auth_tokens.txt or microg-accounts-*.json"
        
        guard panel.runModal() == .OK, let url = panel.url,
              let data = try? Data(contentsOf: url) else {
            return
        }
        
        if url.pathExtension.lowercased() == "json" {
            importMicroGJSON(data: data)
            return
        }
        
        guard let content = String(data: data, encoding: .utf8) else { return }
        let lines = content.components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { $0.contains("androidId=") && $0.contains("Token=") }
        
        for line in lines {
            if let email = URLComponents(string: "?\(line)")?.queryItems?.first(where: { $0.name == "Email" })?.value?.removingPercentEncoding,
               !email.isEmpty {
                let credential = Credential(email: email, authString: line, addedDate: Date())
                if !credentials.contains(where: { $0.email == credential.email }) {
                    credentials.append(credential)
                }
                KeychainService.shared.saveCredential(credential)
                if appState.selectedAccountEmail == nil {
                    appState.selectedAccountEmail = credential.email
                }
            }
        }
        loadCredentials()
    }
    
    private func showImportError(_ message: String) {
        let alert = NSAlert()
        alert.alertStyle = .warning
        alert.messageText = "Import Failed"
        alert.informativeText = message
        alert.addButton(withTitle: "OK")
        alert.runModal()
    }

    private func importMicroGJSON(data: Data) {
        guard let json = try? JSONSerialization.jsonObject(with: data) else {
            showImportError("The selected file is not valid JSON.")
            return
        }
        var rawAccounts: [[String: Any]] = []
        if let arr = json as? [[String: Any]] {
            rawAccounts = arr
        } else if let dict = json as? [String: Any], let arr = dict["accounts"] as? [[String: Any]] {
            rawAccounts = arr
        }
        guard !rawAccounts.isEmpty else {
            showImportError("No accounts found in JSON. Expected an array of accounts or an object with an \"accounts\" array.")
            return
        }
        
        var androidId = credentials.compactMap { cred in
            URLComponents(string: "?\(cred.authString)")?.queryItems?.first(where: { $0.name == "androidId" })?.value
        }.first
        
        if androidId == nil || androidId?.isEmpty == true {
            let alert = NSAlert()
            alert.messageText = "Enter MicroG Android ID"
            alert.informativeText = "Found in MicroG RE → Accounts → Device registration (16-char hex)."
            alert.addButton(withTitle: "Import")
            alert.addButton(withTitle: "Cancel")
            let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 260, height: 24))
            input.placeholderString = "e.g. 3a7f9c12e4b80123"
            alert.accessoryView = input
            guard alert.runModal() == .alertFirstButtonReturn else { return }
            let val = input.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !val.isEmpty else { return }
            androidId = val
        }
        
        guard let deviceId = androidId else { return }
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-._~"))
        let service = "oauth2:openid https://www.googleapis.com/auth/mobileapps.native https://www.googleapis.com/auth/photos.native"
            .addingPercentEncoding(withAllowedCharacters: allowed) ?? ""
        let sig = "24bb24c05e47e0aefa68a58a766179d9b613a600"
        
        var importedCount = 0
        for acc in rawAccounts {
            guard let email = (acc["email"] as? String ?? acc["name"] as? String), !email.isEmpty,
                  let token = (acc["token"] as? String ?? acc["password"] as? String), !token.isEmpty else { continue }
            let encEmail = email.addingPercentEncoding(withAllowedCharacters: allowed) ?? email
            let encToken = token.addingPercentEncoding(withAllowedCharacters: allowed) ?? token
            let authString = [
                "androidId=\(deviceId)",
                "app=com.google.android.apps.photos",
                "client_sig=\(sig)",
                "callerPkg=com.google.android.apps.photos",
                "callerSig=\(sig)",
                "device_country=us",
                "Email=\(encEmail)",
                "google_play_services_version=255070225",
                "lang=en_US",
                "oauth2_foreground=1",
                "operatorCountry=us",
                "sdk_version=36",
                "service=\(service)",
                "source=android",
                "system_partition=1",
                "Token=\(encToken)"
            ].joined(separator: "&")
            
            let credential = Credential(email: email, authString: authString, addedDate: Date())
            KeychainService.shared.saveCredential(credential)
            if appState.selectedAccountEmail == nil {
                appState.selectedAccountEmail = credential.email
            }
            importedCount += 1
        }
        if importedCount == 0 {
            showImportError("No valid accounts with \"email\" and \"token\" fields were found in the JSON file.")
            return
        }
        loadCredentials()
    }
}

struct AccountRow: View {
    let credential: Credential
    let isSelected: Bool
    let onSelect: () -> Void
    let onDelete: () -> Void
    
    @State private var isHovered = false
    
    var body: some View {
        HStack {
            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(isSelected ? .blue : .secondary)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(credential.email)
                    .font(.subheadline)
                
                Text("Added \(credential.addedDate.formatted(date: .abbreviated, time: .omitted))")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
            
            Spacer()
            
            if isHovered {
                Button {
                    onDelete()
                } label: {
                    Image(systemName: "trash")
                        .foregroundStyle(.red)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(8)
        .background(isSelected ? Color.blue.opacity(0.1) : (isHovered ? Color.primary.opacity(0.05) : Color.clear))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .contentShape(Rectangle())
        .onTapGesture {
            onSelect()
        }
        .onHover { hovering in
            isHovered = hovering
        }
    }
}

struct AddCredentialSheet: View {
    let onAdd: (Credential) -> Void
    
    @Environment(\.dismiss) private var dismiss
    @State private var authString = ""
    @State private var validationResult: CredentialValidationResult?
    @State private var isValidating = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Add Account")
                .font(.title2.weight(.semibold))
            
            Text("Paste your credential string from the ADB logcat output:")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            TextEditor(text: $authString)
                .font(.system(.caption, design: .monospaced))
                .frame(height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(Color.primary.opacity(0.2))
                )
                .onChange(of: authString) { _, newValue in
                    validateCredential(newValue)
                }
            
            if let result = validationResult {
                HStack {
                    Image(systemName: result.isValid ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundStyle(result.isValid ? .green : .red)
                    
                    if result.isValid, let email = result.email {
                        Text("Account: \(email)")
                            .font(.subheadline)
                    } else if let error = result.error {
                        Text(error)
                            .font(.subheadline)
                            .foregroundStyle(.red)
                    }
                }
            }
            
            HStack {
                Spacer()
                
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)
                
                Button("Add Account") {
                    if let email = validationResult?.email {
                        let credential = Credential(
                            email: email,
                            authString: authString,
                            addedDate: Date()
                        )
                        onAdd(credential)
                        dismiss()
                    }
                }
                .keyboardShortcut(.defaultAction)
                .disabled(validationResult?.isValid != true)
            }
        }
        .padding(24)
        .frame(width: 420)
    }
    
    private func validateCredential(_ string: String) {
        guard !string.isEmpty else {
            validationResult = nil
            return
        }
        
        let result = CredentialValidator.validate(string)
        validationResult = result
    }
}

struct CredentialValidationResult {
    let isValid: Bool
    let email: String?
    let error: String?
}

enum CredentialValidator {
    static func validate(_ authString: String) -> CredentialValidationResult {
        let requiredFields = ["androidId", "Email", "Token", "client_sig", "service"]
        
        var params: [String: String] = [:]
        let pairs = authString.split(separator: "&")
        
        for pair in pairs {
            let keyValue = pair.split(separator: "=", maxSplits: 1)
            if keyValue.count == 2 {
                params[String(keyValue[0])] = String(keyValue[1])
            }
        }
        
        var missingFields: [String] = []
        for field in requiredFields {
            if params[field] == nil || params[field]?.isEmpty == true {
                missingFields.append(field)
            }
        }
        
        if !missingFields.isEmpty {
            return CredentialValidationResult(
                isValid: false,
                email: nil,
                error: "Missing: \(missingFields.joined(separator: ", "))"
            )
        }
        
        guard let email = params["Email"], !email.isEmpty else {
            return CredentialValidationResult(
                isValid: false,
                email: nil,
                error: "Email not found"
            )
        }
        
        return CredentialValidationResult(
            isValid: true,
            email: email.removingPercentEncoding ?? email,
            error: nil
        )
    }
}
