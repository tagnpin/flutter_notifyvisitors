import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nv_flutter_sdk_app/shared/native/native_advertising.dart';
import 'package:nv_flutter_sdk_app/shared/utils/advertising_info.dart';

final advertisingInfoProvider =
    FutureProvider.autoDispose<AdvertisingInfo>((ref) async {
  final data = await NativeAdvertising.getAdvertisingInfo();
  return AdvertisingInfo(
    advertisingId: data['advertisingId'] as String?,
    limitAdTracking: data['limitAdTracking'] == true,
    trackingStatus: data['trackingStatus'] as String? ?? 'Unavailable',
  );
});
