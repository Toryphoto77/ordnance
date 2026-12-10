import 'package:drift/drift.dart' show Value;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

Future<void> showAccessoryForm(
  BuildContext context,
  AppDatabase db,
  String firearmId, [
  FirearmAccessory? existing,
]) async {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(text: existing?.name ?? '');
  final category = TextEditingController(text: existing?.category ?? '');
  final installed = TextEditingController(
    text: existing?.installedAt == null ? '' : ordDate(existing!.installedAt!),
  );
  final notes = TextEditingController(text: existing?.notes ?? '');
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(existing == null ? 'Add accessory' : 'Edit accessory'),
      content: Form(
        key: form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OrdFormField(controller: name, label: 'Name', validator: ordRequired),
              OrdFormField(controller: category, label: 'Category', hint: 'Optic, light, holster…', validator: ordRequired),
              OrdFormField(controller: installed, label: 'Installed date (optional)', hint: 'yyyy-MM-dd', validator: _optionalDate),
              OrdFormField(controller: notes, label: 'Notes (optional)', maxLines: 2),
            ],
          ),
        ),
      ),
      actions: [
        if (existing != null)
          TextButton(
            onPressed: () async {
              await (db.delete(db.firearmAccessories)..where((t) => t.id.equals(existing.id))).go();
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: OrdColors.danger)),
          ),
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
        FilledButton(
          onPressed: () async {
            if (!form.currentState!.validate()) return;
            await db.into(db.firearmAccessories).insertOnConflictUpdate(
                  FirearmAccessoriesCompanion.insert(
                    id: existing?.id ?? const Uuid().v4(),
                    firearmId: firearmId,
                    name: name.text.trim(),
                    category: category.text.trim(),
                    installedAt: Value(installed.text.trim().isEmpty ? null : ordParseDate(installed.text)),
                    notes: Value(ordBlankToNull(notes.text)),
                  ),
                );
            if (dialogContext.mounted) Navigator.pop(dialogContext);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
  name.dispose();
  category.dispose();
  installed.dispose();
  notes.dispose();
}

Future<void> showMaintenanceForm(
  BuildContext context,
  AppDatabase db,
  String firearmId, [
  MaintenanceRecord? existing,
]) async {
  final form = GlobalKey<FormState>();
  final kind = TextEditingController(text: existing?.kind ?? '');
  final performed = TextEditingController(
    text: existing == null ? ordDate(DateTime.now()) : ordDate(existing.performedAt),
  );
  final notes = TextEditingController(text: existing?.notes ?? '');
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(existing == null ? 'Add maintenance' : 'Edit maintenance'),
      content: Form(
        key: form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              OrdFormField(controller: kind, label: 'Service', hint: 'Cleaning, inspection, repair…', validator: ordRequired),
              OrdFormField(controller: performed, label: 'Date', hint: 'yyyy-MM-dd', validator: (value) => value != null && ordParseDate(value) != null ? null : 'Use yyyy-MM-dd'),
              OrdFormField(controller: notes, label: 'Notes (optional)', maxLines: 3),
            ],
          ),
        ),
      ),
      actions: [
        if (existing != null)
          TextButton(
            onPressed: () async {
              await (db.delete(db.maintenanceRecords)..where((t) => t.id.equals(existing.id))).go();
              if (dialogContext.mounted) Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: OrdColors.danger)),
          ),
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
        FilledButton(
          onPressed: () async {
            if (!form.currentState!.validate()) return;
            await db.into(db.maintenanceRecords).insertOnConflictUpdate(
                  MaintenanceRecordsCompanion.insert(
                    id: existing?.id ?? const Uuid().v4(),
                    firearmId: firearmId,
                    kind: kind.text.trim(),
                    performedAt: ordParseDate(performed.text)!,
                    notes: Value(ordBlankToNull(notes.text)),
                  ),
                );
            if (dialogContext.mounted) Navigator.pop(dialogContext);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
  kind.dispose();
  performed.dispose();
  notes.dispose();
}

String? _optionalDate(String? value) =>
    value == null || value.trim().isEmpty || ordParseDate(value) != null
        ? null
        : 'Use yyyy-MM-dd';
