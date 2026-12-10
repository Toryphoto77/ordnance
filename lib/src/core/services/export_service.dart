import 'dart:typed_data';

import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ExportService {
  const ExportService(this._db);

  final AppDatabase _db;

  Future<String> firearmsCsv() async {
    final firearms = await _db.select(_db.firearms).get();
    final rows = <List<Object?>>[
      ['id', 'manufacturer', 'model', 'chambering', 'serial_number', 'base_round_count', 'lifetime_rounds', 'acquired_at', 'barrel_length_mm', 'overall_length_mm', 'weight_g', 'notes'],
    ];
    for (final gun in firearms) {
      rows.add([
        gun.id, gun.manufacturer, gun.model, gun.chambering, gun.serialNumber,
        gun.baseRoundCount, await _db.lifetimeRounds(gun.id), gun.acquiredAt?.toIso8601String(),
        gun.barrelLengthMm, gun.overallLengthMm, gun.weightG, gun.notes,
      ]);
    }
    return _csv(rows);
  }

  Future<String> ammunitionCsv() async {
    final lots = await _db.select(_db.ammunitionLots).get();
    final rows = <List<Object?>>[
      ['id', 'cartridge', 'manufacturer', 'product', 'lot_number', 'acquired_quantity', 'remaining_rounds', 'acquired_at', 'notes'],
    ];
    for (final lot in lots) {
      rows.add([
        lot.id, lot.cartridge, lot.manufacturer, lot.product, lot.lotNumber,
        lot.quantity, await _db.ammunitionRemaining(lot.id), lot.acquiredAt?.toIso8601String(), lot.notes,
      ]);
    }
    return _csv(rows);
  }

  Future<String> rangeSessionsCsv() async {
    final sessions = await _db.select(_db.rangeSessions).get();
    final rows = <List<Object?>>[
      ['id', 'occurred_at', 'firearm_id', 'firearm', 'ammunition_lot_id', 'user_recipe_id', 'distance_m', 'conditions', 'rounds', 'observed_moa_correction', 'notes'],
    ];
    for (final session in sessions) {
      final firearm = await _db.firearmById(session.firearmId);
      rows.add([
        session.id, session.occurredAt.toIso8601String(), session.firearmId,
        firearm == null ? null : '${firearm.manufacturer} ${firearm.model}',
        session.ammunitionLotId, session.userRecipeId, session.distanceM,
        session.conditions, session.rounds, session.observedMoaCorrection, session.notes,
      ]);
    }
    return _csv(rows);
  }

  Future<String> rangeGroupsCsv() async {
    final groups = await _db.select(_db.rangeGroups).get();
    final rows = <List<Object?>>[
      ['id', 'session_id', 'group_index', 'shots', 'size_mm', 'poi_x_mm', 'poi_y_mm', 'notes'],
      ...groups.map((group) => [group.id, group.sessionId, group.groupIndex, group.shots, group.sizeMm, group.poiXMm, group.poiYMm, group.notes]),
    ];
    return _csv(rows);
  }

  Future<String> recipesCsv() async {
    final recipes = await _db.select(_db.userRecipes).get();
    final rows = <List<Object?>>[
      ['id', 'name', 'cartridge', 'charge_gr', 'coal_in', 'bullet_id', 'powder_id', 'primer_id', 'case_id', 'reference_series_id', 'source_type', 'source_note', 'status', 'created_at', 'updated_at'],
      ...recipes.map((recipe) => [
        recipe.id, recipe.name, recipe.cartridge, recipe.chargeGr, recipe.coalIn,
        recipe.bulletId, recipe.powderId, recipe.primerId, recipe.caseId,
        recipe.referenceSeriesId, recipe.sourceType, recipe.sourceNote, recipe.status,
        recipe.createdAt.toIso8601String(), recipe.updatedAt.toIso8601String(),
      ]),
    ];
    return _csv(rows);
  }

  Future<Map<String, String>> allCsv() async => {
        'firearms': await firearmsCsv(),
        'ammunition': await ammunitionCsv(),
        'range_sessions': await rangeSessionsCsv(),
        'range_groups': await rangeGroupsCsv(),
        'recipes': await recipesCsv(),
      };

  Future<Uint8List> buildPdfSummary() async {
    final firearms = await _db.select(_db.firearms).get();
    final lots = await _db.select(_db.ammunitionLots).get();
    final sessions = await _db.select(_db.rangeSessions).get();
    final recipes = await _db.select(_db.userRecipes).get();
    final firearmRows = <List<String>>[];
    for (final gun in firearms) {
      firearmRows.add([
        '${gun.manufacturer} ${gun.model}', gun.chambering,
        '${await _db.lifetimeRounds(gun.id)}', '${gun.baseRoundCount}',
      ]);
    }
    final ammunitionRows = <List<String>>[];
    for (final lot in lots) {
      ammunitionRows.add([
        '${lot.manufacturer} ${lot.product}', lot.cartridge,
        '${lot.quantity}', '${await _db.ammunitionRemaining(lot.id)}',
      ]);
    }
    final document = pw.Document();
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (context) => [
          pw.Text('ORDNANCE', style: pw.TextStyle(fontSize: 12, color: PdfColor.fromInt(0xFFC07A3E), letterSpacing: 2)),
          pw.Text('Local records summary', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
          pw.Text('Generated ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}'),
          pw.SizedBox(height: 8),
          pw.Text('Record summary only - not loading advice. No predicted trajectories or recommendations are included.'),
          pw.SizedBox(height: 20),
          pw.Text('Totals', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
          pw.Text('${firearms.length} firearms · ${lots.length} ammunition lots · ${sessions.length} range sessions · ${sessions.fold<int>(0, (sum, row) => sum + row.rounds)} rounds logged · ${recipes.length} user recipes'),
          pw.SizedBox(height: 20),
          _pdfTable('Firearms', ['Firearm', 'Chambering', 'Lifetime rounds', 'Base rounds'], firearmRows),
          _pdfTable('Ammunition', ['Product', 'Cartridge', 'Acquired', 'Remaining'], ammunitionRows),
          _pdfTable('User recipe records', ['Name', 'Cartridge', 'Source type', 'Source note'], recipes.map((r) => [r.name, r.cartridge, r.sourceType, r.sourceNote]).toList()),
          pw.SizedBox(height: 16),
          pw.Text('No account, cloud sync, advertising or analytics. Keep this export secure: it can contain serial numbers and personal notes.', style: const pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
    return document.save();
  }

  pw.Widget _pdfTable(String title, List<String> headers, List<List<String>> rows) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 20),
      child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
        pw.Text(title, style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
        pw.SizedBox(height: 6),
        if (rows.isEmpty)
          pw.Text('No records')
        else
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: rows,
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 9),
            cellStyle: const pw.TextStyle(fontSize: 8),
            cellPadding: const pw.EdgeInsets.all(4),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
          ),
      ]),
    );
  }

  static String _csv(List<List<Object?>> rows) => rows.map((row) => row.map(_cell).join(',')).join('\r\n');

  static String _cell(Object? value) {
    if (value == null) return '';
    var text = value.toString();
    if (value is String && text.isNotEmpty && '=+-@'.contains(text[0])) text = "'$text";
    return '"${text.replaceAll('"', '""')}"';
  }
}
