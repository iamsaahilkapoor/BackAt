import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/preset_model.dart';

class PresetService {
  const PresetService();

  static const String assetPath = 'assets/presets.json';

  Future<List<ServicePreset>> loadPresets({AssetBundle? bundle}) async {
    final source = bundle ?? rootBundle;
    final raw = await source.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['presets'] as List<dynamic>? ?? const [];
    return list
        .map((e) => ServicePreset.fromJson(e as Map<String, dynamic>))
        .toList(growable: false);
  }
}
