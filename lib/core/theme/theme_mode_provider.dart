import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../constants/app_config.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';

  Box<String> get _box => Hive.box<String>(AppConfig.settingsBox);

  @override
  ThemeMode build() =>
      ThemeMode.values.asNameMap()[_box.get(_key)] ?? ThemeMode.system;

  void set(ThemeMode mode) {
    state = mode;
    unawaited(_box.put(_key, mode.name));
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);