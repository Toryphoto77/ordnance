import 'dart:io';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:firearms_catalog/src/app/app.dart';
import 'package:firearms_catalog/src/app/bootstrap.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/db/seed_importer.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(
      DatabaseConnection(
        NativeDatabase.memory(),
        closeStreamsSynchronously: true,
      ),
    );
  });

  tearDown(() async {
    await db.close();
  });

  testWidgets('first launch requires the safety notice', (tester) async {
    await _pumpApp(tester, db, accepted: false);

    expect(find.text('Before you start'), findsOneWidget);
    final continueButton =
        tester.widget<FilledButton>(find.byType(FilledButton));
    expect(continueButton.onPressed, isNull);

    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Your armory is empty'), findsOneWidget);
    expect(await db.metaValue('disclaimer_ack_version'), '1');
  });

  testWidgets('three tabs are reachable and catalog states its policy',
      (tester) async {
    await _pumpApp(tester, db, accepted: true);

    expect(find.text('Armory'), findsWidgets);
    await tester.tap(find.text('Catalog'));
    await tester.pumpAndSettle();

    expect(find.text('No verified entries yet'), findsOneWidget);
    expect(find.text('PROVENANCE ONLY'), findsOneWidget);

    await tester.tap(find.text('Range'));
    await tester.pumpAndSettle();
    expect(find.text('Range log is next'), findsOneWidget);
  });

  testWidgets('verified catalog entry and its source are shown',
      (tester) async {
    await SeedImporter(db).importJson(
      _asset('assets/data/catalog_seed.json'),
    );
    await _pumpApp(tester, db, accepted: true);

    await tester.tap(find.text('Catalog'));
    await tester.pumpAndSettle();

    expect(find.text('GLOCK 17 Gen5'), findsOneWidget);
    expect(find.text('VERIFIED'), findsOneWidget);
    expect(find.text('GLOCK, Inc.'), findsOneWidget);
    expect(find.text('7.95 in'), findsOneWidget);
    expect(find.text('1.56 lb'), findsOneWidget);
  });

  testWidgets('settings persists the display unit system', (tester) async {
    await _pumpApp(tester, db, accepted: true);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Version 4.0.0 (54)'), findsOneWidget);
    await tester.tap(find.text('Metric'));
    await tester.pumpAndSettle();

    expect(await db.metaValue('unit_system'), 'metric');
  });
}

Future<void> _pumpApp(
  WidgetTester tester,
  AppDatabase db, {
  required bool accepted,
  UnitSystem units = UnitSystem.imperial,
}) async {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        bootstrapProvider.overrideWithValue(
          BootstrapState(disclaimerAccepted: accepted, units: units),
        ),
      ],
      child: const OrdnanceApp(),
    ),
  );
  await tester.pumpAndSettle();
}

String _asset(String path) => File(path).readAsStringSync();

