import AdSupport
import AppTrackingTransparency
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {

    
    override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
      
      var nvMode:String? = nil

       #if DEBUG
           nvMode = "debug"
       #else
           nvMode = "live"
      #endif
      
      
      /// SAFELY read int values
      let nvAccountBrnadIDStr = Bundle.main.object(forInfoDictionaryKey: "nvBrandID") as? String
      let nvAccountBrnadIDInt = Int(nvAccountBrnadIDStr ?? "") ?? 0
      
      /// SAFELY read string values
      let nvAccountSecretKey = Bundle.main.object(forInfoDictionaryKey: "nvSecretKey") as? String ?? ""
      let config = NVConfiguration()
      config.brandID = nvAccountBrnadIDInt
      config.secretKey = nvAccountSecretKey
      config.appMode = nvMode
      
      UNUserNotificationCenter.current().delegate = self
     // NotifyvisitorsPlugin.
      //NotifyvisitorsPlugin
    //  NotifyvisitorsPlugin.initialize(withBrandId: nvAccountBrnadIDInt, secretKey: nvAccountSecretKey, launchingOptions: launchOptions)
      NotifyvisitorsPlugin.nvRegister(withConfiguration: config)
      NotifyvisitorsPlugin.registerPush(withDelegate: self, app: application, launchOptions: launchOptions)
      
      //GeneratedPluginRegistrant.register(with: self)
      
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
    
    func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
        let messenger = engineBridge.applicationRegistrar.messenger()

        FlutterMethodChannel(name: "native.appVersionInfo", binaryMessenger: messenger)
            .setMethodCallHandler { [weak self] call, result in
                guard call.method == "getAppVersionInfo", let self = self else {
                    result(FlutterMethodNotImplemented)
                    return
                }
                result(self.appInfo())
            }

        FlutterMethodChannel(name: "native.advertising", binaryMessenger: messenger)
            .setMethodCallHandler { [weak self] call, result in
                guard call.method == "getAdvertisingInfo", let self = self else {
                    result(FlutterMethodNotImplemented)
                    return
                }
                result(self.advertisingInfo())
            }
    }

    private func appInfo() -> [String: Any] {
        let bundle = Bundle.main
        let device = UIDevice.current
        let brandId = Int(bundle.object(forInfoDictionaryKey: "nvBrandID") as? String ?? "") ?? 0
        let secret = bundle.object(forInfoDictionaryKey: "nvSecretKey") as? String ?? ""

        var info: [String: Any] = [
            "platform": "iOS",
            "osVersion": device.systemVersion,
            "configured": brandId > 0 && !secret.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
        ]
        info["appVersion"] = bundle.object(forInfoDictionaryKey: "CFBundleShortVersionString")
        info["buildNumber"] = bundle.object(forInfoDictionaryKey: "CFBundleVersion")
        info["deviceId"] = device.identifierForVendor?.uuidString
        if brandId > 0 {
            info["brandId"] = String(brandId)
        }
        return info
    }

    private func advertisingInfo() -> [String: Any] {
        let manager = ASIdentifierManager.shared()
        let status: String
        let isAllowed: Bool
        if #available(iOS 14, *) {
            let authorization = ATTrackingManager.trackingAuthorizationStatus
            isAllowed = authorization == .authorized
            switch authorization {
            case .authorized: status = "Authorized"
            case .denied: status = "Denied"
            case .restricted: status = "Restricted"
            case .notDetermined: status = "Not requested"
            @unknown default: status = "Unavailable"
            }
        } else {
            isAllowed = manager.isAdvertisingTrackingEnabled
            status = isAllowed ? "Allowed" : "Limited"
        }

        var info: [String: Any] = ["trackingStatus": status, "limitAdTracking": !isAllowed]
        if isAllowed {
            let id = manager.advertisingIdentifier.uuidString
            if id != "00000000-0000-0000-0000-000000000000" {
                info["advertisingId"] = id
            }
        }
        return info
    }
    
//    override func applicationDidEnterBackground(_ application: UIApplication) {
//        print("[Flutter]-[AppDelegate]: applicationDidEnterBackground")
//      //  NotifyvisitorsPlugin.applicationDidEnterBackground(application)
//    }
    
//    override func applicationWillEnterForeground(_ application: UIApplication) {
//        print("[Flutter]-[AppDelegate]: applicationWillEnterForeground")
//       // NotifyvisitorsPlugin.applicationWillEnterForeground(application)
//    }
    
//    override func applicationDidBecomeActive(_ application: UIApplication) {
//        print("[Flutter]-[AppDelegate]: applicationDidBecomeActive")
//       // NotifyvisitorsPlugin.applicationDidBecomeActive(application)
//    }
    
//    override func applicationWillTerminate(_ application: UIApplication) {
//        print("[Flutter]-[AppDelegate]: applicationWillTerminate")
//        
//        NotifyvisitorsPlugin.applicationWillTerminate()
//    }
    
//    override func application(_ app: UIApplication, open url: URL, options: [UIApplication.OpenURLOptionsKey : Any] = [:]) -> Bool {
//        print("[Flutter]-[AppDelegate]: application open url")
//        //NotifyvisitorsPlugin.openUrl(app, open: url)
//        return super.application(app, open: url)
//    }
    
//    override func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
//        print("[Flutter]-[AppDelegate]: didRegisterForRemoteNotificationsWithDeviceToken")
//        //NotifyvisitorsPlugin.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
//    }
    
//    override func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
//        print("[Flutter]-[AppDelegate]: didFailToRegisterForRemoteNotificationsWithError")
//       // NotifyvisitorsPlugin.application(application, didFailToRegisterForRemoteNotificationsWithError: error)
//    }
    
//    override func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
//        print("[Flutter]-[AppDelegate]: willPresent:Notification")
//       // NotifyvisitorsPlugin.willPresent(notification, withCompletionHandler: completionHandler)
//    }
    
//    override func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any], fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
//        print("[Flutter]-[AppDelegate]: didReceiveRemoteNotification:fetchCompletionHandler")
//       // NotifyvisitorsPlugin.application(application, didReceiveRemoteNotification: userInfo, fetchCompletionHandler: completionHandler)
//    }
    
//    override func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
//        print("[Flutter]-[AppDelegate]: didReceive:UNNotificationResponse")
//      //  NotifyvisitorsPlugin.didReceive(response)
//    }
    
}
