import 'package:drift/drift.dart' show OrderingTerm;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_button.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'recipe_safety.dart';
import 'recipe_service.dart';

class RecipeEditPage extends ConsumerStatefulWidget {
  const RecipeEditPage({super.key, this.recipe});

  final UserRecipe? recipe;

  @override
  ConsumerState<RecipeEditPage> createState() => _RecipeEditPageState();
}

class _RecipeEditPageState extends ConsumerState<RecipeEditPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _cartridge;
  late final TextEditingController _charge;
  late final TextEditingController _coal;
  late final TextEditingController _sourceType;
  late final TextEditingController _sourceNote;
  late final TextEditingController _revisionNote;
  late final Future<_RecipeOptions> _options;
  String? _bulletId;
  String? _powderId;
  String? _primerId;
  String? _caseId;
  String? _referenceSeriesId;
  bool _acknowledged = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final recipe = widget.recipe;
    _name = TextEditingController(text: recipe?.name ?? '');
    _cartridge = TextEditingController(text: recipe?.cartridge ?? '');
    _charge = TextEditingController(text: recipe == null ? '' : '${recipe.chargeGr}');
    _coal = TextEditingController(text: recipe?.coalIn == null ? '' : '${recipe!.coalIn}');
    _sourceType = TextEditingController(text: recipe?.sourceType ?? '');
    _sourceNote = TextEditingController(text: recipe?.sourceNote ?? '');
    _revisionNote = TextEditingController();
    _bulletId = recipe?.bulletId;
    _powderId = recipe?.powderId;
    _primerId = recipe?.primerId;
    _caseId = recipe?.caseId;
    _referenceSeriesId = recipe?.referenceSeriesId;
    _options = _loadOptions(ref.read(databaseProvider));
  }

  Future<_RecipeOptions> _loadOptions(AppDatabase db) async {
    final results = await Future.wait([
      db.select(db.bullets).get(),
      db.select(db.powders).get(),
      db.select(db.primers).get(),
      db.select(db.cases).get(),
      (db.select(db.loadSeries)..orderBy([(t) => OrderingTerm(expression: t.cartridge)])).get(),
    ]);
    return _RecipeOptions(
      bullets: results[0] as List<Bullet>,
      powders: results[1] as List<Powder>,
      primers: results[2] as List<Primer>,
      cases: results[3] as List<Case>,
      series: results[4] as List<LoadSery>,
    );
  }

  @override
  void dispose() {
    for (final controller in [_name, _cartridge, _charge, _coal, _sourceType, _sourceNote, _revisionNote]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (!_acknowledged) return;
    final now = DateTime.now().toUtc();
    final existing = widget.recipe;
    final recipe = UserRecipe(
      id: existing?.id ?? const Uuid().v4(),
      name: _name.text.trim(),
      cartridge: _cartridge.text.trim(),
      bulletId: _bulletId,
      powderId: _powderId,
      primerId: _primerId,
      caseId: _caseId,
      referenceSeriesId: _referenceSeriesId,
      coalIn: _coal.text.trim().isEmpty ? null : double.parse(_coal.text),
      chargeGr: double.parse(_charge.text),
      sourceType: _sourceType.text.trim(),
      sourceNote: _sourceNote.text.trim(),
      status: existing?.status ?? 'active',
      disclaimerAckedAt: now,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );
    setState(() => _saving = true);
    try {
      final result = await RecipeService(ref.read(databaseProvider)).saveRecipe(
        recipe,
        note: ordBlankToNull(_revisionNote.text),
      );
      if (!mounted) return;
      if (result.warning != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result.warning!)));
      }
      context.pop();
    } on RecipeValidationException catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe == null ? 'New user recipe' : 'Edit user recipe')),
      body: FutureBuilder<_RecipeOptions>(
        future: _options,
        builder: (context, snapshot) {
          final options = snapshot.data;
          if (options == null) return const Center(child: CircularProgressIndicator());
          return Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text('User recipes are records only. Ordnance never recommends them.', style: TextStyle(color: OrdColors.warning)),
                const SizedBox(height: 16),
                OrdFormField(controller: _name, label: 'Recipe name', validator: ordRequired),
                OrdFormField(controller: _cartridge, label: 'Exact cartridge', validator: ordRequired),
                OrdFormField(controller: _charge, label: 'Powder charge (grains)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: (value) {
                  final charge = double.tryParse(value ?? '');
                  return charge == null || charge <= 0 ? 'Enter a positive charge in grains' : null;
                }),
                OrdFormField(controller: _coal, label: 'COAL (inches, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
                _dropdown('Bullet (optional)', _bulletId, options.bullets.map((e) => MapEntry(e.id, '${e.manufacturer} ${e.name}')).toList(), (value) => _bulletId = value),
                _dropdown('Powder (optional)', _powderId, options.powders.map((e) => MapEntry(e.id, '${e.manufacturer} ${e.name}')).toList(), (value) => _powderId = value),
                _dropdown('Primer (optional)', _primerId, options.primers.map((e) => MapEntry(e.id, '${e.manufacturer} ${e.name}')).toList(), (value) => _primerId = value),
                _dropdown('Case (optional)', _caseId, options.cases.map((e) => MapEntry(e.id, '${e.manufacturer} ${e.name}')).toList(), (value) => _caseId = value),
                _dropdown('Exact published reference (optional)', _referenceSeriesId, options.series.map((e) => MapEntry(e.id, '${e.cartridge} · ${e.id}')).toList(), (value) => _referenceSeriesId = value),
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text('START/MAX checks use only explicit START and MAX points in this exact series. No interpolation or closest matching.', style: TextStyle(fontSize: 12, color: OrdColors.textMuted)),
                ),
                OrdFormField(controller: _sourceType, label: 'Source type', hint: 'Published manual, personal record…', validator: ordRequired),
                OrdFormField(controller: _sourceNote, label: 'Source note', hint: 'Document, edition, page, date and relevant details', validator: ordRequired, maxLines: 3),
                OrdFormField(controller: _revisionNote, label: 'Revision note (optional)'),
                CheckboxListTile(
                  value: _acknowledged,
                  contentPadding: EdgeInsets.zero,
                  activeColor: OrdColors.copper,
                  onChanged: (value) => setState(() => _acknowledged = value ?? false),
                  title: const Text('I verified this record against its source and accept the reloading safety notice.'),
                ),
                const SizedBox(height: 12),
                OrdButton(label: 'Save recipe and revision', icon: Icons.check, onPressed: _saving || !_acknowledged ? null : _save),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _dropdown(String label, String? value, List<MapEntry<String, String>> entries, ValueChanged<String?> update) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: entries.any((entry) => entry.key == value) ? value : '',
        isExpanded: true,
        decoration: InputDecoration(labelText: label, filled: true, fillColor: OrdColors.surface),
        items: [
          const DropdownMenuItem(value: '', child: Text('None')),
          ...entries.map((entry) => DropdownMenuItem(value: entry.key, child: Text(entry.value, overflow: TextOverflow.ellipsis))),
        ],
        onChanged: (next) => setState(() => update(next == null || next.isEmpty ? null : next)),
      ),
    );
  }
}

class _RecipeOptions {
  const _RecipeOptions({required this.bullets, required this.powders, required this.primers, required this.cases, required this.series});

  final List<Bullet> bullets;
  final List<Powder> powders;
  final List<Primer> primers;
  final List<Case> cases;
  final List<LoadSery> series;
}
