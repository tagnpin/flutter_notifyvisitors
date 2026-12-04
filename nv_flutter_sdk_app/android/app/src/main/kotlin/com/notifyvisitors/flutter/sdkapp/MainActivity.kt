package com.notifyvisitors.flutter.sdkapp

import android.os.Build
import android.provider.Settings
import com.google.android.gms.ads.identifier.AdvertisingIdClient
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        MethodChannel(messenger, "native.appVersionInfo").setMethodCallHandler { call, result ->
            if (call.method == "getAppVersionInfo") {
                result.success(appInfo())
            } else {
                result.notImplemented()
            }
        }
        MethodChannel(messenger, "native.advertising").setMethodCallHandler { call, result ->
            if (call.method == "getAdvertisingInfo") {
                loadAdvertisingInfo(result)
            } else {
                result.notImplemented()
            }
        }
    }

    @Suppress("DEPRECATION")
    private fun appInfo(): Map<String, Any?> {
        val info = packageManager.getPackageInfo(packageName, 0)
        val buildNumber = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            info.longVersionCode
        } else {
            info.versionCode.toLong()
        }
        return mapOf(
            "appVersion" to info.versionName,
            "buildNumber" to buildNumber.toString(),
            "brandId" to BuildConfig.nvBrandID.takeIf { it > 0 }?.toString(),
            "configured" to (BuildConfig.nvBrandID > 0 && BuildConfig.nvSecretKey.isNotBlank()),
            "platform" to "Android",
            "osVersion" to Build.VERSION.RELEASE,
            "deviceId" to Settings.Secure.getString(contentResolver, Settings.Secure.ANDROID_ID),
        )
    }

    private fun loadAdvertisingInfo(result: MethodChannel.Result) {
        Thread {
            val data = try {
                val info = AdvertisingIdClient.getAdvertisingIdInfo(applicationContext)
                val id = info.id?.takeUnless { it == "00000000-0000-0000-0000-000000000000" }
                mapOf(
                    "advertisingId" to id?.takeUnless { info.isLimitAdTrackingEnabled },
                    "limitAdTracking" to info.isLimitAdTrackingEnabled,
                    "trackingStatus" to when {
                        info.isLimitAdTrackingEnabled -> "Limited"
                        id == null -> "Unavailable"
                        else -> "Allowed"
                    },
                )
            } catch (_: Exception) {
                emptyMap()
            }
            runOnUiThread { result.success(data) }
        }.start()
    }
}
