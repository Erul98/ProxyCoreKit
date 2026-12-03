# ProxyCoreKit (XCFramework v3.2.0)

Zero-cert iOS network debugging SDK for **ProxyCore Hybrid v3.2** (supports iOS 15+, Swift 6, iOS Device `arm64` + iOS Simulator `arm64`/`x86_64`).

## Installation

### CocoaPods (Recommended — Debug builds only)

Add to your `Podfile`:

```ruby
pod 'ProxyCoreKit', :git => 'https://github.com/Erul98/ProxyCoreKit.git', :tag => '3.2.0', :configurations => ['Debug']
```

Then run:

```bash
pod install
```

> Using `:configurations => ['Debug']` guarantees `ProxyCoreKit.xcframework` is excluded completely from App Store Release builds.

### Swift Package Manager (Binary XCFramework)

Add package dependency:

```text
https://github.com/Erul98/ProxyCoreKit.git
```

## Quick Start (5 lines of code)

```swift
#if DEBUG
import ProxyCoreKit
#endif

// 1. Start SDK + Bonjour mDNS discovery + Shake Inspector
#if DEBUG
ProxyCore.start(appName: "MyApp Staging", appVersion: "1.0.0", enableShakeInspector: true)
#endif

// 2. If your app uses a custom URLSessionConfiguration (Alamofire / custom URLSession):
let config = URLSessionConfiguration.default
#if DEBUG
ProxyCore.configure(sessionConfiguration: config)
#endif
```

## Features

- **Zero-Cert Capture**: Intercepts `URLSession` requests in-process via `ProxyCoreURLProtocol` without installing a Root CA or disabling SSL pinning.
- **Shake-to-Open Inspector**: Shake the iPhone (or press `⌘⌃Z` in Simulator) to inspect the last 200 requests (including Request/Response Headers and **Copy cURL**), copy Jira Markdown bug reports, or **Send to Desktop**.
- **Map Local Sync**: Mock API rules created on ProxyCore Desktop Hub sync in real time over WebSocket (`/ws/sdk-ingest`) and execute directly in RAM.
- **QR Scanner & Manual Fallback**: Scan the ProxyCore Desktop Hub QR code directly from the Inspector (requires `NSCameraUsageDescription` in host `Info.plist`) or connect manually via `ProxyCore.connectManually(wsURL:)` if corporate Wi-Fi blocks Bonjour mDNS (`_proxycore._tcp`).
