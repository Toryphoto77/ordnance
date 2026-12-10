import 'package:drift/drift.dart' show Value;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/units/unit_provider.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:firearms_catalog/src/core/widgets/ord_button.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

class FirearmEditPage extends ConsumerStatefulWidget {
  const FirearmEditPage({super.key, this.firearm, this.catalogGun});

  final Firearm? firearm;
  final CatalogGun? catalogGun;

  @override
  ConsumerState<FirearmEditPage> createState() => _FirearmEditPageState();
}

class _FirearmEditPageState extends ConsumerState<FirearmEditPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _manufacturer;
  late final TextEditingController _model;
  late final TextEditingController _chambering;
  late final TextEditingController _baseRounds;
  late final TextEditingController _serial;
  late final TextEditingController _acquired;
  late final TextEditingController _barrel;
  late final TextEditingController _overall;
  late final TextEditingController _weight;
  late final TextEditingController _notes;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final firearm = widget.firearm;
    final catalog = widget.catalogGun;
    final units = ref.read(unitSystemProvider);
    String length(double? mm) => mm == null
        ? ''
        : Units.formatNumber(
            units == UnitSystem.imperial ? Units.mmToIn(mm) : mm,
            maxDecimals: 2,
          );
    _manufacturer = TextEditingController(
      text: firearm?.manufacturer ?? catalog?.manufacturer ?? '',
    );
    _model = TextEditingController(text: firearm?.model ?? catalog?.model ?? '');
    _chambering = TextEditingController(
      text: firearm?.chambering ?? catalog?.cartridge ?? '',
    );
    _baseRounds = TextEditingController(text: '${firearm?.baseRoundCount ?? 0}');
    _serial = TextEditingController(text: firearm?.serialNumber ?? '');
    _acquired = TextEditingController(
      text: firearm?.acquiredAt == null ? '' : ordDate(firearm!.acquiredAt!),
    );
    _barrel = TextEditingController(
      text: length(firearm?.barrelLengthMm ?? catalog?.barrelLengthMm),
    );
    _overall = TextEditingController(
      text: length(firearm?.overallLengthMm ?? catalog?.overallLengthMm),
    );
    final weight = firearm?.weightG ?? catalog?.weightG;
    _weight = TextEditingController(
      text: weight == null
          ? ''
          : Units.formatNumber(
              units == UnitSystem.imperial ? Units.gToLb(weight) : weight,
              maxDecimals: 2,
            ),
    );
    _notes = TextEditingController(text: firearm?.notes ?? '');
  }

  @override
  void dispose() {
    for (final controller in [
      _manufacturer,
      _model,
      _chambering,
      _baseRounds,
      _serial,
      _acquired,
      _barrel,
      _overall,
      _weight,
      _notes,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final units = ref.read(unitSystemProvider);
    final now = DateTime.now().toUtc();
    double? lengthInMm(String text) {
      if (text.trim().isEmpty) return null;
      final value = double.parse(text);
      return units == UnitSystem.imperial ? Units.inToMm(value) : value;
    }

    final weightText = _weight.text.trim();
    final weight = weightText.isEmpty ? null : double.parse(weightText);
    final companion = FirearmsCompanion.insert(
      id: widget.firearm?.id ?? const Uuid().v4(),
      manufacturer: _manufacturer.text.trim(),
      model: _model.text.trim(),
      chambering: _chambering.text.trim(),
      baseRoundCount: Value(int.parse(_baseRounds.text)),
      serialNumber: Value(ordBlankToNull(_serial.text)),
      acquiredAt: Value(
        _acquired.text.trim().isEmpty ? null : ordParseDate(_acquired.text),
      ),
      barrelLengthMm: Value(lengthInMm(_barrel.text)),
      overallLengthMm: Value(lengthInMm(_overall.text)),
      weightG: Value(
        weight == null
            ? null
            : units == UnitSystem.imperial
                ? weight * 453.59237
                : weight,
      ),
      notes: Value(ordBlankToNull(_notes.text)),
      createdAt: widget.firearm?.createdAt ?? now,
      updatedAt: now,
    );
    await ref.read(databaseProvider).into(ref.read(databaseProvider).firearms).insertOnConflictUpdate(companion);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final units = ref.watch(unitSystemProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.firearm == null ? 'Add firearm' : 'Edit firearm')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            OrdFormField(controller: _manufacturer, label: 'Manufacturer', validator: ordRequired),
            OrdFormField(controller: _model, label: 'Model', validator: ordRequired),
            OrdFormField(controller: _chambering, label: 'Exact chambering', hint: 'For example: 9x19 mm', validator: ordRequired),
            OrdFormField(controller: _baseRounds, label: 'Base round count', hint: 'Rounds before app records', keyboardType: TextInputType.number, validator: ordNonNegativeInt),
            OrdFormField(controller: _serial, label: 'Serial number (optional)'),
            OrdFormField(
              controller: _acquired,
              label: 'Acquired date (optional)',
              hint: 'yyyy-MM-dd',
              validator: (value) => value == null || value.trim().isEmpty || ordParseDate(value) != null ? null : 'Use yyyy-MM-dd',
            ),
            OrdFormField(controller: _barrel, label: 'Barrel length (${units == UnitSystem.imperial ? 'in' : 'mm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
            OrdFormField(controller: _overall, label: 'Overall length (${units == UnitSystem.imperial ? 'in' : 'mm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
            OrdFormField(controller: _weight, label: 'Weight (${units == UnitSystem.imperial ? 'lb' : 'g'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
            OrdFormField(controller: _notes, label: 'Notes (optional)', maxLines: 3),
            const SizedBox(height: 8),
            OrdButton(label: 'Save firearm', icon: Icons.check, onPressed: _saving ? null : _save),
          ],
        ),
      ),
    );
  }
}
