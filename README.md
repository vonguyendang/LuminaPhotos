# LuminaPhotos

**LuminaPhotos** is a native macOS Google Photos uploader with album support, IPv6 MTU resilience, and built-in MicroG JSON credential import.

## Features

- **Native macOS Experience**: Built with SwiftUI for a lightweight, responsive interface that integrates seamlessly with macOS.
- **High-Speed Concurrent Uploads**: Multi-threaded upload engine with configurable concurrency (`1–5+` parallel tasks).
- **Unlimited Storage Support**: Spoofs Pixel device identity where applicable for Google Photos "Storage Saver" or "Original Quality" backups.
- **Album Support (New & Existing)**:
  - **New Album**: Enter an album name before dropping files; LuminaPhotos automatically creates the album and adds all uploaded items.
  - **Existing Album**: Switch to *Existing Album* and paste an Album ID or full Google Photos album URL (`https://photos.google.com/album/...`).
- **Built-in MicroG Credential Import**:
  - Import accounts directly from `microg-accounts-YYYYMMDD-HHMM.json` (exported from **MicroG RE**) without running external Python scripts.
  - Also supports batch-importing `gpmc_auth_tokens.txt` or pasting individual `auth` strings.
- **Multi-Account Management**: Store and switch between multiple Google Photos accounts securely in the **macOS Keychain**.
- **Drag-and-Drop & Folder Sync**: Drop individual files or entire nested folders (with recursive scanning and duplicate hash checking).
- **Copy / Move Mode**: Choose to keep local files or move them to Trash after a verified upload.

## System Requirements

- macOS 14.0 (Sonoma) or later
- Apple Silicon or Intel-based Mac
- Google Photos account credentials (via MicroG RE backup JSON, `gpmc-auth-extractor`, or ADB)

## Building from Source

Ensure you have Xcode or Swift Command Line Tools installed:

```bash
git clone https://github.com/<YOUR_USERNAME>/LuminaPhotos.git
cd LuminaPhotos
./build_app.sh
```

This builds a release binary and packages `LuminaPhotos` into `LuminaPhotos.app` in the project root.

## Credential Configuration

### Option 1: Direct MicroG RE JSON Import (Recommended, No Root)

1. Open **MicroG RE** on your Android device → **Accounts** → **Back up accounts** to export `microg-accounts-YYYYMMDD-HHMM.json`.
2. In LuminaPhotos, open **Accounts** → **Import File...** and select the `.json` file.
3. If prompted, enter your 16-character hex **MicroG Android ID** (found in **MicroG RE → Accounts → Device registration**).

### Option 2: Using `gpmc-auth-extractor` (`gpmc_auth_tokens.txt`)

1. Run `extract_gpmc_auth.py` from `gpmc-auth-extractor` to generate `gpmc_auth_tokens.txt`.
2. In LuminaPhotos, open **Accounts** → **Import File...** and select `gpmc_auth_tokens.txt`.

### Option 3: ADB Logcat (GmsCore + Google Photos ReVanced)

1. Install **GmsCore** and **Google Photos ReVanced** on an Android device or emulator.
2. Monitor authentication traffic:
   ```bash
   adb logcat | grep "auth%2Fphotos.native"
   ```
3. Paste the captured `auth` string into **Accounts → Add Account**.

## Troubleshooting

### Upload Error: `The operation couldn't be completed. Message too long`
This error (`NSPOSIXErrorDomain Code=40`) is typically caused by an IPv6 MTU / Path MTU Discovery issue on your network or router when uploading larger files.

**Fix:**
1. Open **System Settings → Network → Wi-Fi** (or your active Ethernet connection) → **Details... → TCP/IP**.
2. Change **Configure IPv6** from **Automatically** to **Link-local only**, then click **OK**.
3. Retry the upload.

## Technical Architecture

- **UI Framework**: SwiftUI
- **Concurrency**: Swift Concurrency (`async`/`await`)
- **Data Serialization**: `SwiftProtobuf`
- **Security**: `KeychainAccess` for encrypted credential storage in macOS Keychain

## License

Distributed under the MIT License. See `LICENSE` for more information.

## Acknowledgments

**Disclaimer: LuminaPhotos is an independent project and is not associated with, endorsed by, or affiliated with Google LLC.**

LuminaPhotos is built upon and extends the work of:
- [**AuroraPhotos**](https://github.com/mariusangelmann/AuroraPhotos) by **mariusangelmann** — the foundational native macOS SwiftUI client and upload engine.
- [**gotohp**](https://github.com/xob0t/gotohp) & [**gpmc**](https://github.com/xob0t/gpmc) by **xob0t** — reverse-engineered Google Photos mobile Protobuf RPCs (including album creation and media assignment).
- [**gpmc-auth-extractor**](https://github.com/mian196/gpmc-auth-extractor) by **mian196** — MicroG RE backup JSON (`microg-accounts-*.json`) credential extraction workflow.
