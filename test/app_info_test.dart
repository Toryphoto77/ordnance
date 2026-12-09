import 'dart:io';

import 'package:firearms_catalog/src/core/app_info.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('displayed version matches pubspec', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final match = RegExp(r'^version:\s*([0-9.]+)\+([0-9]+)',
            multiLine: true)
        .firstMatch(pubspec);

    expect(match, isNotNull, reason: 'pubspec.yaml has no version');
    expect(match!.group(1), kAppVersion);
    expect(int.parse(match.group(2)!), kAppBuild);
  });
}
