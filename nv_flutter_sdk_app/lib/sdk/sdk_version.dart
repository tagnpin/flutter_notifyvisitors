import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaml/yaml.dart';

final sdkVersionProvider = FutureProvider<String>((ref) async {
  final manifest = await rootBundle.loadString(
    'assets/nvecta_flutter_sdk_pubspec.yaml',
  );
  final pubspec = loadYaml(manifest);
  final version = pubspec is YamlMap ? pubspec['version'] : null;
  if (version is! String || version.trim().isEmpty) {
    throw const FormatException('NVECTA Flutter SDK version is missing');
  }
  return version;
});
