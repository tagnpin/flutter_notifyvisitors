# Push Notifications (Flutter iOS)

This guide explains how to configure Push Notifications for the NotifyVisitors Flutter SDK on iOS.

**Official Documentation**
https://www.nvecta.com/docs/flutter-push-notifications

---

## Overview

This guide covers:

- APNs configuration
- Registering for push notifications
- Configuring Xcode capabilities
- Handling notification callbacks
- Rich notifications using Notification Service Extension

<br>

> **Integration methods**
>
> The push notification setup supports both Simplified Integration and Manual Integration.
>
> - **Simplified Integration (`flutter_notifyvisitors` 1.6.6 and later):** You must register for push notifications using the `registerPush` function. APNs registration callbacks and notification delegate forwarding are handled automatically by the SDK.
> - **Manual Integration:** You must register for push notifications using the `registerPush` function and manually forward APNs registration callbacks and notification delegates to the SDK.

**Note:** The APNs configuration, Xcode capabilities, and Rich Notification setup remain the same for both integration methods.

---

## Prerequisites

Before proceeding, ensure that:

- The NotifyVisitors Flutter SDK has been integrated successfully.
- Your iOS application is configured and builds successfully.
- You have access to your Apple Developer Account.
- You have access to the NVECTA Dashboard.

---

# 1. Configure APNs in the NVECTA Dashboard

Before configuring your application, upload your Apple Push Notification credentials to the NVECTA Dashboard.

### Generate an APNs Authentication Key

Create an APNs Authentication Key (`.p8`) from your Apple Developer account.

For detailed instructions, refer to:

- [APNs Auth Keys](https://docs.notifyvisitors.com/docs/apns-auth-keys)

### Upload the APNs Authentication Key

In the NVECTA Dashboard:

```
Settings
    └── App Push
            └── iOS
```

Configure the following:

- Enable Push Notifications
- Select **APNs Auth Key** as the authentication type
- Upload the generated `.p8` file
- Enter the required Apple Developer credentials
- Save the configuration

> **Important**
>
> Ensure that all Apple Developer credentials are entered exactly as provided. Incorrect values may prevent push notifications from being delivered.

---

# 2. Configure Push Notifications in Your App

The iOS application must:

- Register for remote notifications
- Enable Push Notification capabilities
- Forward APNs registration callbacks and notification delegates when using Manual Integration.
- Configure a Notification Service Extension (recommended)

---

## 2.1 Register for Push Notifications

Import the User Notifications framework and adopt the `UNUserNotificationCenterDelegate` protocol.

### Swift

```swift
import UserNotifications

@main
class AppDelegate: FlutterAppDelegate, UNUserNotificationCenterDelegate
```

<details>
<summary>Objective-C</summary>

```objective-c
#import <UserNotifications/UserNotifications.h>

@interface AppDelegate () <UNUserNotificationCenterDelegate>
@end
```

</details>

After initializing the SDK in `didFinishLaunchingWithOptions`, register for push notifications.

**This registration step is required for both Simplified Integration and Manual Integration.**

### Swift

```swift
UNUserNotificationCenter.current().delegate = self

NotifyvisitorsPlugin.registerPush(
    withDelegate: self,
    app: application,
    launchOptions: launchOptions
)
```

<details>
<summary>Objective-C</summary>

```objective-c
[UNUserNotificationCenter currentNotificationCenter].delegate = self;

[NotifyvisitorsPlugin RegisterPushWithDelegate:self
                                           App:application
                                 launchOptions:launchOptions];
```

</details>

---

### Forward APNs Registration Callbacks

<badge color="warning">Manual Integration only</badge>

If you are using Manual Integration, forward the following APNs registration callbacks to the SDK.

**For Simplified Integration, these callbacks are handled automatically. You do not need to add them manually.**

#### Swift

```swift
func application(
    _ application: UIApplication,
    didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data
) {
    NotifyvisitorsPlugin.application(
        application,
        didRegisterForRemoteNotificationsWithDeviceToken: deviceToken
    )
}

func application(
    _ application: UIApplication,
    didFailToRegisterForRemoteNotificationsWithError error: Error
) {
    NotifyvisitorsPlugin.application(
        application,
        didFailToRegisterForRemoteNotificationsWithError: error
    )
}
```

<details>
<summary>Objective-C</summary>

```objective-c
- (void)application:(UIApplication *)application
didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {

    [NotifyvisitorsPlugin application:application
didRegisterForRemoteNotificationsWithDeviceToken:deviceToken];
}

- (void)application:(UIApplication *)application
didFailToRegisterForRemoteNotificationsWithError:(NSError *)error {

    [NotifyvisitorsPlugin application:application
didFailToRegisterForRemoteNotificationsWithError:error];
}
```

</details>

---

## 2.2 Configure Xcode Capabilities

Open your iOS project in Xcode and select:

```
Runner
    └── Signing & Capabilities
```

Enable the following capabilities:

### Push Notifications

Add the **Push Notifications** capability if it is not already enabled.

![Push Notifications Capability](images/ios/push-notification/PushCapabilities_NV_SDK.png)

### Background Modes

Enable **Background Modes** and select:

- Background fetch
- Remote notifications

![Background Modes Capabilities](images/ios/push-notification/BgModeCapabilities_NV_SDK.png)

These capabilities are required for reliable push notification delivery and background processing.

---

## 2.3 Forward Notification Delegates

<badge color="warning">Manual Integration only</badge>

If you are using Manual Integration, forward the following notification callbacks to the SDK.

**For Simplified Integration, notification delegate forwarding is handled automatically. You do not need to add these methods manually.**

### Swift

```swift
func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
) {
    NotifyvisitorsPlugin.willPresent(
        notification,
        withCompletionHandler: completionHandler
    )
}

func application(
    _ application: UIApplication,
    didReceiveRemoteNotification userInfo: [AnyHashable : Any],
    fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void
) {
    NotifyvisitorsPlugin.application(
        application,
        didReceiveRemoteNotification: userInfo
    )
}

func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
) {
    NotifyvisitorsPlugin.didReceive(response)
}
```

<details>
<summary>Objective-C</summary>

```objective-c
- (void)userNotificationCenter:(UNUserNotificationCenter *)center
       willPresentNotification:(UNNotification *)notification
         withCompletionHandler:(void (^)(UNNotificationPresentationOptions))completionHandler {

    [NotifyvisitorsPlugin willPresentNotification:notification
                           withCompletionHandler:completionHandler];
}

- (void)application:(UIApplication *)application
didReceiveRemoteNotification:(NSDictionary *)userInfo
fetchCompletionHandler:(void (^)(UIBackgroundFetchResult))completionHandler {

    [NotifyvisitorsPlugin application:application
didReceiveRemoteNotification:userInfo
fetchCompletionHandler:completionHandler];
}

- (void)userNotificationCenter:(UNUserNotificationCenter *)center
didReceiveNotificationResponse:(UNNotificationResponse *)response
         withCompletionHandler:(void (^)(void))completionHandler {

    [NotifyvisitorsPlugin didReceiveNotificationResponse:response];
}
```

</details>

---

# 3. Enable Rich Notifications (Recommended)

By default, iOS displays only the notification title and body.

To enable advanced notification features such as:

- Images
- Audio
- Video
- Action Buttons
- Badge Count Updates
- Delivery Tracking

configure a **[Notification Service Extension](/docs/ios-notification-service-extension.md)** together with an **App Group**.

The [Notification Service Extension](/docs/ios-notification-service-extension.md) guide includes setup for both Swift Package Manager and CocoaPods.

---

# 4. Verify Integration

After completing the configuration:

- Build and run the application.
- Accept the notification permission prompt.
- Confirm that the device has been successfully registered with APNs. You can verify this in the Xcode console by searching for the following logs:

  ```text
  [NVECTA]-[INFO]: SubscriptionID for push notification = 5ffc7cf51a553aXXXXXXXXXXXXXXX
  [NVECTA]-[INFO]: Send subscriptionID to notifyvisitors panel.
  [NVECTA]-[INFO]: Successfully subscribed to notifyvisitors push notifications.
  ```

- If the above logs are not printed, check the Xcode console for the error logged regaring pusg registration, review the error message and resolve the underlying issue before proceeding.
- Send a test push notification from the NVECTA Dashboard.
- Verify that notifications are received on the device.
- [**Validate push**](https://support.nvecta.com/support/solutions/articles/84000399426-test-push-notifications) registration, push delivery, and click tracking are working correctly by sending a test push notification

<br>
If Rich Notifications are configured, verify that images, action buttons, and delivery tracking work as expected.

## 🛠️ Troubleshooting

- [Common Issues](./ios-specific-troubleshooting.md)
- If you are still facing issue then you can refer to our detailed **[Push Troubleshooting](https://docs.nvecta.com/docs/push-notification-troubleshooting)** documentation on our website.

---

# Support

If you encounter any issues during integration:

- Contact the NVECTA Support Team.
- Raise a support request from the NVECTA Dashboard.
