import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/units/unit_provider.dart';
import 'package:firearms_catalog/src/core/units/units.dart';
import 'package:firearms_catalog/src/core/widgets/ord_button.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

class RangeSessionEditPage extends ConsumerStatefulWidget {
  const RangeSessionEditPage({super.key, this.session, this.initialFirearmId});

  final RangeSession? session;
  final String? initialFirearmId;

  @override
  ConsumerState<RangeSessionEditPage> createState() => _RangeSessionEditPageState();
}

class _RangeSessionEditPageState extends ConsumerState<RangeSessionEditPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _date;
  late final TextEditingController _distance;
  late final TextEditingController _conditions;
  late final TextEditingController _rounds;
  late final TextEditingController _moa;
  late final TextEditingController _notes;
  late final Future<_RangeOptions> _options;
  final List<_GroupDraft> _groups = [];
  String? _firearmId;
  String? _loadReference;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final session = widget.session;
    final units = ref.read(unitSystemProvider);
    _firearmId = session?.firearmId ?? widget.initialFirearmId;
    _loadReference = session?.ammunitionLotId != null
        ? 'lot:${session!.ammunitionLotId}'
        : session?.userRecipeId != null
            ? 'recipe:${session!.userRecipeId}'
            : null;
    _date = TextEditingController(text: session == null ? ordDate(DateTime.now()) : ordDate(session.occurredAt));
    _distance = TextEditingController(
      text: session?.distanceM == null
          ? ''
          : Units.formatNumber(units == UnitSystem.imperial ? session!.distanceM! / 0.9144 : session!.distanceM!, maxDecimals: 2),
    );
    _conditions = TextEditingController(text: session?.conditions ?? '');
    _rounds = TextEditingController(text: session == null ? '' : '${session.rounds}');
    _moa = TextEditingController(text: session?.observedMoaCorrection == null ? '' : '${session!.observedMoaCorrection}');
    _notes = TextEditingController(text: session?.notes ?? '');
    _options = _loadOptions();
  }

  Future<_RangeOptions> _loadOptions() async {
    final db = ref.read(databaseProvider);
    final units = ref.read(unitSystemProvider);
    final results = await Future.wait([
      db.select(db.firearms).get(),
      db.select(db.ammunitionLots).get(),
      db.select(db.userRecipes).get(),
      widget.session == null
          ? Future.value(const <RangeGroup>[])
          : (db.select(db.rangeGroups)
                ..where((t) => t.sessionId.equals(widget.session!.id))
                ..orderBy([(t) => OrderingTerm(expression: t.groupIndex)]))
              .get(),
    ]);
    for (final group in results[3] as List<RangeGroup>) {
      _groups.add(_GroupDraft(group, units));
    }
    return _RangeOptions(
      firearms: results[0] as List<Firearm>,
      lots: results[1] as List<AmmunitionLot>,
      recipes: results[2] as List<UserRecipe>,
    );
  }

  @override
  void dispose() {
    for (final controller in [_date, _distance, _conditions, _rounds, _moa, _notes]) {
      controller.dispose();
    }
    for (final group in _groups) {
      group.dispose();
    }
    super.dispose();
  }

  Future<void> _save(_RangeOptions options) async {
    if (!_form.currentState!.validate() || _firearmId == null) {
      if (_firearmId == null) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Select a firearm.')));
      return;
    }
    final firearm = options.firearms.firstWhere((row) => row.id == _firearmId);
    String? lotId;
    String? recipeId;
    if (_loadReference?.startsWith('lot:') == true) {
      lotId = _loadReference!.substring(4);
      final lot = options.lots.where((row) => row.id == lotId).singleOrNull;
      if (lot == null || lot.cartridge != firearm.chambering) {
        _mismatch();
        return;
      }
    } else if (_loadReference?.startsWith('recipe:') == true) {
      recipeId = _loadReference!.substring(7);
      final recipe = options.recipes.where((row) => row.id == recipeId).singleOrNull;
      if (recipe == null || recipe.cartridge != firearm.chambering) {
        _mismatch();
        return;
      }
    }
    final units = ref.read(unitSystemProvider);
    final now = DateTime.now().toUtc();
    final distance = _distance.text.trim().isEmpty ? null : double.parse(_distance.text);
    final session = RangeSessionsCompanion.insert(
      id: widget.session?.id ?? const Uuid().v4(),
      occurredAt: ordParseDate(_date.text)!,
      firearmId: _firearmId!,
      ammunitionLotId: Value(lotId),
      userRecipeId: Value(recipeId),
      distanceM: Value(distance == null ? null : units == UnitSystem.imperial ? distance * 0.9144 : distance),
      conditions: Value(ordBlankToNull(_conditions.text)),
      rounds: int.parse(_rounds.text),
      observedMoaCorrection: Value(_moa.text.trim().isEmpty ? null : double.parse(_moa.text)),
      notes: Value(ordBlankToNull(_notes.text)),
      createdAt: widget.session?.createdAt ?? now,
      updatedAt: now,
    );
    setState(() => _saving = true);
    final db = ref.read(databaseProvider);
    await db.transaction(() async {
      await db.into(db.rangeSessions).insertOnConflictUpdate(session);
      await (db.delete(db.rangeGroups)..where((t) => t.sessionId.equals(session.id.value))).go();
      for (var index = 0; index < _groups.length; index++) {
        final group = _groups[index];
        double? metric(String text) {
          if (text.trim().isEmpty) return null;
          final value = double.parse(text);
          return units == UnitSystem.imperial ? Units.inToMm(value) : value;
        }
        await db.into(db.rangeGroups).insert(
              RangeGroupsCompanion.insert(
                id: const Uuid().v4(),
                sessionId: session.id.value,
                groupIndex: index + 1,
                shots: int.parse(group.shots.text),
                sizeMm: Value(metric(group.size.text)),
                poiXMm: Value(metric(group.x.text)),
                poiYMm: Value(metric(group.y.text)),
                notes: Value(ordBlankToNull(group.notes.text)),
              ),
            );
      }
    });
    if (mounted) context.pop();
  }

  void _mismatch() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ammunition or recipe cartridge must exactly match the firearm chambering.')));
  }

  @override
  Widget build(BuildContext context) {
    final units = ref.watch(unitSystemProvider);
    return Scaffold(
      appBar: AppBar(title: Text(widget.session == null ? 'New range session' : 'Edit range session')),
      body: FutureBuilder<_RangeOptions>(
        future: _options,
        builder: (context, snapshot) {
          final options = snapshot.data;
          if (options == null) return const Center(child: CircularProgressIndicator());
          final firearm = options.firearms.where((row) => row.id == _firearmId).singleOrNull;
          final lots = options.lots.where((row) => row.cartridge == firearm?.chambering).toList();
          final recipes = options.recipes.where((row) => row.cartridge == firearm?.chambering).toList();
          final loadEntries = [
            const MapEntry('', 'No ammunition / recipe linked'),
            ...lots.map((lot) => MapEntry('lot:${lot.id}', '${lot.manufacturer} ${lot.product} · ${lot.cartridge}')),
            ...recipes.map((recipe) => MapEntry('recipe:${recipe.id}', 'User recipe: ${recipe.name} · ${recipe.cartridge}')),
          ];
          if (!loadEntries.any((entry) => entry.key == _loadReference)) _loadReference = null;
          return Form(
            key: _form,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                if (options.firearms.isEmpty)
                  const Padding(padding: EdgeInsets.only(bottom: 16), child: Text('Add a firearm before logging a session.')),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: DropdownButtonFormField<String>(
                    initialValue: options.firearms.any((row) => row.id == _firearmId) ? _firearmId : null,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Firearm', filled: true),
                    items: options.firearms.map((row) => DropdownMenuItem(value: row.id, child: Text('${row.manufacturer} ${row.model} · ${row.chambering}'))).toList(),
                    onChanged: (value) => setState(() {
                      _firearmId = value;
                      _loadReference = null;
                    }),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: DropdownButtonFormField<String>(
                    key: ValueKey(_firearmId),
                    initialValue: _loadReference ?? '',
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Matching ammunition or user recipe (optional)', filled: true),
                    items: loadEntries.map((entry) => DropdownMenuItem(value: entry.key, child: Text(entry.value, overflow: TextOverflow.ellipsis))).toList(),
                    onChanged: (value) => setState(() => _loadReference = value),
                  ),
                ),
                OrdFormField(controller: _date, label: 'Date', hint: 'yyyy-MM-dd', validator: (value) => value != null && ordParseDate(value) != null ? null : 'Use yyyy-MM-dd'),
                OrdFormField(controller: _rounds, label: 'Rounds fired', keyboardType: TextInputType.number, validator: ordPositiveInt),
                OrdFormField(controller: _distance, label: 'Distance (${units == UnitSystem.imperial ? 'yd' : 'm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
                OrdFormField(controller: _conditions, label: 'Conditions (optional)', hint: 'Weather, position, rest, light…'),
                OrdFormField(controller: _moa, label: 'Observed MOA correction (optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), validator: ordOptionalNumber),
                OrdFormField(controller: _notes, label: 'Session notes (optional)', maxLines: 3),
                Row(
                  children: [
                    Text('Groups', style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    TextButton.icon(onPressed: () => setState(() => _groups.add(_GroupDraft.empty())), icon: const Icon(Icons.add), label: const Text('Add group')),
                  ],
                ),
                ..._groups.asMap().entries.map((entry) => _groupCard(entry.key, units)),
                const SizedBox(height: 12),
                const Text('Observations only. Ordnance does not predict trajectories or provide a ballistic solver.', style: TextStyle(fontSize: 12, color: OrdColors.textMuted)),
                const SizedBox(height: 16),
                OrdButton(label: 'Save range session', icon: Icons.check, onPressed: _saving ? null : () => _save(options)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _groupCard(int index, UnitSystem units) {
    final group = _groups[index];
    return OrdCard(
      child: Column(
        children: [
          Row(children: [Text('Group ${index + 1}'), const Spacer(), IconButton(onPressed: () => setState(() => _groups.removeAt(index)), icon: const Icon(Icons.close))]),
          OrdFormField(controller: group.shots, label: 'Shots', keyboardType: TextInputType.number, validator: ordPositiveInt),
          OrdFormField(controller: group.size, label: 'Observed size (${units == UnitSystem.imperial ? 'in' : 'mm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true), validator: ordOptionalNumber),
          OrdFormField(controller: group.x, label: 'POI X (${units == UnitSystem.imperial ? 'in' : 'mm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), validator: ordOptionalNumber),
          OrdFormField(controller: group.y, label: 'POI Y (${units == UnitSystem.imperial ? 'in' : 'mm'}, optional)', keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), validator: ordOptionalNumber),
          OrdFormField(controller: group.notes, label: 'Group notes (optional)'),
        ],
      ),
    );
  }
}

class _RangeOptions {
  const _RangeOptions({required this.firearms, required this.lots, required this.recipes});
  final List<Firearm> firearms;
  final List<AmmunitionLot> lots;
  final List<UserRecipe> recipes;
}

class _GroupDraft {
  _GroupDraft.empty()
      : shots = TextEditingController(),
        size = TextEditingController(),
        x = TextEditingController(),
        y = TextEditingController(),
        notes = TextEditingController();

  factory _GroupDraft(RangeGroup group, UnitSystem units) {
    String metric(double? value) => value == null
        ? ''
        : Units.formatNumber(units == UnitSystem.imperial ? Units.mmToIn(value) : value, maxDecimals: 3);
    final draft = _GroupDraft.empty();
    draft.shots.text = '${group.shots}';
    draft.size.text = metric(group.sizeMm);
    draft.x.text = metric(group.poiXMm);
    draft.y.text = metric(group.poiYMm);
    draft.notes.text = group.notes ?? '';
    return draft;
  }

  final TextEditingController shots;
  final TextEditingController size;
  final TextEditingController x;
  final TextEditingController y;
  final TextEditingController notes;

  void dispose() {
    for (final controller in [shots, size, x, y, notes]) {
      controller.dispose();
    }
  }
}
