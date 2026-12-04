# ProxyCoreKit (XCFramework v3.3.0)

Zero-cert iOS network debugging SDK for **ProxyCore Hybrid v3.3** (supports iOS 15+, Swift 6, iOS Device `arm64` + iOS Simulator `arm64`/`x86_64`).

## What's new in 3.3.0

- **Runtime enable, no `#if DEBUG` inside the SDK.** The SDK does nothing until the app calls `ProxyCore.start(...)`. You decide at runtime whether to start it, for example from an Info.plist key that only your dev build sets.
- **Every `URLSession` is captured.** Sessions built from `URLSessionConfiguration.default` / `.ephemeral` after `start` are intercepted, so Alamofire `Session` and third-party SDKs no longer need `configure(sessionConfiguration:)`. You can turn this off with `interceptAllSessions: false`.
- **Redaction.** `Authorization`, `Cookie`, `Set-Cookie`, API-key headers and keys such as `password`, `token`, `otp`, `access_token` are masked before a flow is stored or sent to the Desktop Hub. You can extend this with `RedactionPolicy.default(addingHeaderNames:keys:)`.
- **Hub pairing.** The Desktop Hub QR code now carries a pairing key (`?pk=`). The SDK stores the key and never sends it. Both sides prove they hold it (HMAC-SHA256 over fresh nonces) before any device info or traffic leaves the app, so a host that only advertises `_proxycore._tcp` receives nothing. Scan the QR once per Hub. `ProxyCore.unpair()` forgets the key.
- **Requires ProxyCore Hub 3.3.0 or later.** Older Hubs don't do the pairing handshake.

## Installation

### CocoaPods (recommended)

Link the pod only into the target you ship to developers and QA, never into the App Store target. The SDK contains camera code (QR scanner), so App Store Connect would require `NSCameraUsageDescription` for any binary that includes it.

```ruby
target 'MyApp-Dev' do
  pod 'ProxyCoreKit', :git => 'https://github.com/Erul98/ProxyCoreKit.git', :tag => '3.3.0'
end
```

```bash
pod install
```

### Swift Package Manager (Binary XCFramework)

```text
https://github.com/Erul98/ProxyCoreKit.git   (Exact Version 3.3.0)
```

## Quick start

Call `start` early, before the app creates its `URLSession` / Alamofire `Session`:

```swift
import ProxyCoreKit

if Bundle.main.object(forInfoDictionaryKey: "ENABLE_NETWORK_LOGGER") as? Bool == true {
    ProxyCore.start(
        appName: "MyApp Staging",
        appVersion: "1.0.0",
        enableShakeInspector: true
        // interceptAllSessions: true (default)
        // redaction: .default(addingHeaderNames: ["x-session-id"], keys: ["cvv"])
    )
}
```

Then open the Inspector (shake, or `⌃⌘Z` in Simulator), tap the QR button and scan the code from **Connect & Certs** in the Desktop Hub.

### Host Info.plist

| Key | Why |
| :--- | :--- |
| `NSCameraUsageDescription` | QR scanner in the Inspector |
| `NSLocalNetworkUsageDescription` | Connecting to the Hub on the LAN |
| `NSBonjourServices` = `_proxycore._tcp` | mDNS discovery of the Hub |
| `NSAppTransportSecurity` → `NSAllowsLocalNetworking` = `YES` | `ws://` connection to a LAN IP |

## Features

- **Zero-Cert Capture**: Intercepts `URLSession` requests in-process via `ProxyCoreURLProtocol` without installing a Root CA or disabling SSL pinning.
- **Shake-to-Open Inspector**: Shake the iPhone (or press `⌃⌘Z` in Simulator) to inspect the last 200 requests (including Request/Response Headers and **Copy cURL**), copy Jira Markdown bug reports, or **Send to Desktop**.
- **Map Local Sync**: Mock API rules created on ProxyCore Desktop Hub sync in real time over WebSocket (`/ws/sdk-ingest`) and execute directly in RAM.
- **QR Pairing & Manual Fallback**: Scan the ProxyCore Desktop Hub QR code from the Inspector, or call `ProxyCore.connectManually(wsURL:)` with the full pairing URL (including `?pk=`) if corporate Wi-Fi blocks Bonjour mDNS (`_proxycore._tcp`).
