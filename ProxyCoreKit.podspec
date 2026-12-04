Pod::Spec.new do |s|
  s.name             = 'ProxyCoreKit'
  s.version          = '3.3.0'
  s.summary          = 'Zero-cert iOS network debugging SDK with Shake Inspector and Map Local Sync.'
  s.description      = <<-DESC
    ProxyCoreKit intercepts URLSession traffic once started at runtime, without requiring a Root CA or bypassing SSL pinning,
    automatically discovers the ProxyCore Desktop Hub over mDNS/Bonjour (with manual WebSocket fallback),
    provides an in-app Shake Inspector, and supports real-time Map Local mocking synced from Desktop.
  DESC

  s.homepage         = 'https://github.com/Erul98/ProxyCoreKit'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'Nguyen Hoang Anh' => 'nguyenhoanganh806@gmail.com' }
  s.source           = { :git => 'https://github.com/Erul98/ProxyCoreKit.git', :tag => s.version.to_s }

  s.ios.deployment_target = '15.0'
  s.swift_version         = '6.0'

  s.vendored_frameworks = 'ProxyCoreKit.xcframework'
  s.frameworks          = 'AVFoundation', 'CryptoKit', 'Foundation', 'Network', 'SwiftUI', 'UIKit'
end
