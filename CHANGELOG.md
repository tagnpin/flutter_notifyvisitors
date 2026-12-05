## CHANGE LOG

### Version 1.7.0 *(December 05, 2026)*
-------------------------------------------
- iOS Updates:
  - Added Swift Package Manager support alongside CocoaPods.
  - System events optimised
- Minor bug fixes
- Code optimisation and performance enhancement.



### Version 1.6.6 *(November 03, 2026)*
-------------------------------------------
- iOS Updates:
  - Simplified SDK integration with a new configuration-based registration function.
  - Updated system event handling.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.6.5 *(Septemer 30, 2026)*
-------------------------------------------
- Android Updates:
  - Removed geofencing-related code and manifest declarations from the SDK to prevent unused geofencing components from being included in applications that do not require geofencing.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.6.4 *(August 03, 2026)*
-------------------------------------------
- iOS Updates:
  - internal event tracking optimisations
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.6.3 *(May 29, 2026)*
-------------------------------------------
- Android Updates:
  - Optimized location manager operations by moving processing from the main thread to a background thread.
  - Added exception handling (`try-catch`) for both location and push notification system prompts to improve stability.
  - Fixed NULL context crash occurring during app launch from the location permission flow.
  - Added additional safety checks while fetching query parameters in the `parseDeepLink` function.
  - Moved database-related initialization processes to a background thread for better performance.
  - Updated GIF push CTA styling:
    - Background changed to transparent.
    - Text color updated to match the accent color.

### Version 1.6.2 *(May 22, 2026)*
-------------------------------------------
- Android Updates:
    - Resolved the ANR issue occurring during deep link query parameter extraction
    - Fixed the NULL context crash triggered while validating push notification permission status on app launch
    - Added title and message support in the GIF Push expanded UI, along with Dark Mode compatibility handling.
- iOS Updates:
    - Events tracking optimised
- Minor bug fixes
- Code optimisation and performance enhancement

### Version 1.6.1 *(April 28, 2026)*
-------------------------------------------
- Android Updates:
  - Fixed minor bug in install attributes & UTM campaigns mapping

### Version 1.6.0 *(March 27, 2026)*
-------------------------------------------
- Android Updates:
  - Introduced Batch Processing for Events, replacing real-time event callbacks
  - Updated callback response behavior to align with batch processing.
  - Fixed Activity Context Cast Exception crash.
  - Fixed missing "nudges" resource field in integers.xml.
  - Minor bug fixes and code optimization improvements.
    - Minor bug fixes
    - Code optimisation and performance enhancement.
- iOS Updates:
  - If tracking permission is enabled in the app and the user grants consent, IDFA will be shared and available in your NVECTA (Notifyvisitors) panel.

### Version 1.5.0 *(January 31, 2026)*
-------------------------------------------
- Android Updates:
  - Changed
    - Migrated Events API to the latest backend APIs.
    - Internal refactoring with no breaking changes to public interfaces.
  - Fixed
    - Resolved an issue where a white box was appearing during the push notification permission prompt.
    - Applied a mitigation for a Play Store Referrer API issue occurring on a background thread, validation pending in production.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.4.1 *(November 13, 2025)*
-------------------------------------------
- Android Updates:
  - install/update logic optimized
- iOS Updates:
  - Native Display code optimised in nudge section
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.4.0 *(July 25, 2025)*
-------------------------------------------
- Android Updates:
  - ANR related bug resolved.
  - Android 35 updates.
  - New Native Display template introduced in nudge section.
- iOS Updates:
  - New Native Display template introduced in nudge section.
- getSessionData() function implimented.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.3.4 *(June 18, 2025)*
-------------------------------------------
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.3.3 *(June 16, 2025)*
-------------------------------------------
- Android Updates:
  - ANR related cache resolved.
  - Crash related to receiver resolved.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.3.2 *(June 13, 2025)*
-------------------------------------------
- Android Updates:
  - ANR related issues resolved.
  - Notification center callback crash resolved.
- iOS Updates
  - Default System events optimised
  - Screen Tracking concept optimised
  - inAppBanner click callback data format updated
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.3.1 *(May 07, 2025)*
-------------------------------------------
- Android Updates:
  - Target SDK set to version 35
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.3.0 *(May 05, 2025)*
-------------------------------------------
- Android Updates:
  - Context related crash in Notification Center resolved.
  - Default System events added.
  - Screen Tracking concept introduced.
  - Default Push icon settings removed from Plugin in Push Notifications.
- iOS Updates
  - Default System events added
  - Screen Tracking concept introduced
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.2.4 *(April 22, 2025)*
-------------------------------------------
- Android Updates:
  - ANR issue resolved
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.2.3 *(February 20, 2025)*
-------------------------------------------
- iOS Updates:
  - Push conversion tracking optimised.
  - Universal Link added as new target for push click (available for all push templates)
  - "Push_Clicked" event callback added in the event response callback for all cta targets of the push notification.
  - Callback added in setUserIdentifier method.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.2.2 *(January 23, 2025)*
-------------------------------------------
- Android Updates:
  - Native Push Permission Prompt white box in background bug resolved.
  - Callback added in show method.
  - In the User request, the cookies handler bug was resolved.  
  - Callback added in userIdentifier method.
  - New target added on push click "Universal Link" (available for all push templates).
  - "Push_Clicked" callback added for all cta targets in the push. This new callback will be received in the getEventResponse()     callback. Till now it has been received only when we set "Navigate to App" from the NotifyVisitors dashboard while creating a push but now we added this in all types of targets which include Navigate to App, Navigate to Web, Share, Navigate to Third-Party App, Call & Universal Link.
  - Callback added on Notification Center's close button.
  - TimerPush dark theme bug resolved.
  - Banner/Survey callback response time minimized.
  - Added new function to receive payload from FCM & send it to NV
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.2.1 *(December 07, 2024)*
-------------------------------------------
- iOS Updates:
  - Push notifications stats optimised.
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.2.0 *(July 19, 2024)*
-------------------------------------------
- Android Updates:
  - App push conversion tracking enabled
  - Push permission prompt on android 13, 14 devices
  - Encryption google play warning bug resolved.
  - Handler added for push registered callback.
- iOS Updates:
  - App push conversion tracking enabled
  - App Privacy manifest plist file included
  - Push and Notification Center Click callback parameters parsed with dataType instead of string only in all format
  - NSUserDefault values updated to fix empty data on app logout
- Minor bug fixes
- Code optimisation and performance enhancement.

### Version 1.1.6 *(DEC 21, 2023)*
-------------------------------------------
- FRAMEWORK INTRODUCED IN IOS
- NEW NOTIFICATION CENTER DATA FORAMAT
- BANNER CALLBACK

### Version 1.1.5 *(SEP 28, 2023)*
-------------------------------------------
- NOTIFICATION COUNT FIX IN ANDROID
- FLOATIING NOTIFICATION FIX IN ANDROID
- Change in Push Permission Count Android

### Version 1.1.4 *(SEP 28, 2023)*
-------------------------------------------
- FCM CORE ISSUE FIX ANDROID

### Version 1.1.3 *(SEP 14, 2023)*
-------------------------------------------
- IMPORT ISSUE FIX ANDROID

### Version 1.1.2 *(SEP 13, 2023)*
-------------------------------------------
- IMPORT ISSUE FIX ANDROID

### Version 1.1.1 *(SEP 13, 2023)*
-------------------------------------------
- IMPORT ISSUE FIX ANDROID

### Version 1.1.0 *(SEP 12, 2023)*
-------------------------------------------
- IOS GEOFENCE CODE REMOVED
- Android Push Prompt Added
- Encryption System Added Android and IOS

### Version 1.0.9 *(FEB 3, 2023)*
-------------------------------------------
- IOS INSTALL COUNT ISSUE FIX

### Version 1.0.8 *(NOV 3, 2022)*
-------------------------------------------
- IOS VARIABLE CONFLICT ISSUE FIX

### Version 1.0.7 *(MAY 25, 2022)*
-------------------------------------------
- IOS EVENTS ATTRIBUTES ISSUE FIXED

### Version 1.0.6 *(MAY 17, 2022)*
-------------------------------------------
- FCM service issue fixed

### Version 1.0.5 *(MAY 6, 2022)*
-------------------------------------------
- Android 12 Support click fixed

### Version 1.0.4 *(MAY 6, 2022)*
-------------------------------------------
- Android 12 Support

### Version 1.0.3 *(March 24, 2022)*
-------------------------------------------
- Null Sound Safty fixed
- New App Inbox

### Version 1.0.2 *(March 24, 2022)*
-------------------------------------------
- Initialize has been renamed to nvInitialize in IOS

### Version 1.0.1 *(March 22, 2022)*
-------------------------------------------
- Swift Support in IOS

### Version 1.0.0 *(July 1, 2021)*
-------------------------------------------
- Initial Release.
- Supports NotifyVisitors Android SDK
- Supports NotifyVisitors IOS SDK


