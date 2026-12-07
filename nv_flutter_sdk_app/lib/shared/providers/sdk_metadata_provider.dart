import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_notifyvisitors/flutter_notifyvisitors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nv_flutter_sdk_app/sdk/models/sdk_metadata.dart';

final sdkMetadataProvider = FutureProvider<SDKMetadata>((ref) async {
  const channel = MethodChannel('native.appVersionInfo');
  final data = await channel.invokeMapMethod<String, Object?>(
    'getAppVersionInfo',
  );
  if (data == null) throw StateError('App information is unavailable');
  return SDKMetadata.fromMap(data);
});

final pushRegistrationProvider =
    FutureProvider.autoDispose<String?>((ref) async {
  final response = await Notifyvisitors.shared
      .getRegistrationToken()
      .timeout(const Duration(seconds: 5));
  final registration = response.trim();
  if (registration.isEmpty || registration == 'null') return null;
  if (registration.startsWith('{')) {
    final token =
        (jsonDecode(registration) as Map<String, dynamic>)['subscriptionId'];
    return token is String && token.isNotEmpty ? token : null;
  }
  return registration;
});
