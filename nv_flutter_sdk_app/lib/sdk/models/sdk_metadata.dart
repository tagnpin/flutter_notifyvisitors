class SDKMetadata {
  final String? appVersion;
  final String? buildNumber;
  final String? brandId;
  final bool configured;
  final String? platform;
  final String? osVersion;
  final String? deviceId;

  SDKMetadata.fromMap(Map<String, Object?> data)
      : appVersion = data['appVersion'] as String?,
        buildNumber = data['buildNumber'] as String?,
        brandId = data['brandId'] as String?,
        configured = data['configured'] == true,
        platform = data['platform'] as String?,
        osVersion = data['osVersion'] as String?,
        deviceId = data['deviceId'] as String?;
}
