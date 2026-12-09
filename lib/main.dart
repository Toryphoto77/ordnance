import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'src/app/app.dart';
import 'src/app/bootstrap.dart';
import 'src/core/db/app_database.dart';
import 'src/core/db/database_provider.dart';
import 'src/core/db/seed_importer.dart';
import 'src/core/units/units.dart';
import 'src/features/legal/disclaimer_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final directory = await getApplicationSupportDirectory();
  final db = openAppDatabase(File('${directory.path}/ordnance.sqlite'));

  String? seedError;
  try {
    final raw = await rootBundle.loadString('assets/data/catalog_seed.json');
    final report = await SeedImporter(db).importJson(raw);
    await db.setMetaValue(
      'last_seed_report',
      jsonEncode(report.toJson()),
    );
  } catch (error) {
    seedError = error.toString();
    await db.setMetaValue(
      'last_seed_report',
      jsonEncode({'error': seedError}),
    );
  }

  final ack = await db.metaValue('disclaimer_ack_version');
  final storedUnits = await db.metaValue('unit_system');
  final units = UnitSystem.values.firstWhere(
    (value) => value.name == storedUnits,
    orElse: () => UnitSystem.imperial,
  );

  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        bootstrapProvider.overrideWithValue(
          BootstrapState(
            disclaimerAccepted: ack == kDisclaimerVersion,
            units: units,
            seedError: seedError,
          ),
        ),
      ],
      child: const OrdnanceApp(),
    ),
  );
}
