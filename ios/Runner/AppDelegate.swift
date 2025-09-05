import UIKit
import Flutter
import flutter_downloader
import GoogleMaps
import FBSDKCoreKit  // <-- Add this import

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      // Google Maps API Key
      GMSServices.provideAPIKey("AIzaSyACtt1uT3NDCjqCAQtJwMDEx66R095M24M")
      
      // Facebook SDK initialization
      ApplicationDelegate.shared.application(
          application,
          didFinishLaunchingWithOptions: launchOptions
      )
      
      // Register Flutter plugins
      GeneratedPluginRegistrant.register(with: self)
      FlutterDownloaderPlugin.setPluginRegistrantCallback(registerPlugins)
      
      return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  // Handle URL opens (for Facebook login)
  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey : Any] = [:]
  ) -> Bool {
      return ApplicationDelegate.shared.application(
          app,
          open: url,
          options: options
      )
  }
}

// Flutter Downloader plugin registration
private func registerPlugins(registry: FlutterPluginRegistry) {
    if (!registry.hasPlugin("FlutterDownloaderPlugin")) {
       FlutterDownloaderPlugin.register(with: registry.registrar(forPlugin: "FlutterDownloaderPlugin")!)
    }
}
