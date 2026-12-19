import UIKit
import fraud_sdk_flutter
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      
      if #available(iOS 15.0, *) {
          let fraudSdkFlutterPlugin = FraudSdkFlutterPlugin()
          OptionsBuilder.build(
            clientId: "test_tenant_ios",
            secret: "secret-0ba302d5-6001-4462-a130-c413f87b689b",
            env: OptionsBuilder.ENV_DEV,
            baseUrl: "https://intelligence-internal.sign3.in/"
          )
          fraudSdkFlutterPlugin.initAsync()
      } 
      
      
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
