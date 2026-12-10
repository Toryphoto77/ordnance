import 'package:drift/drift.dart' show Value;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_empty_state.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class AmmunitionPage extends ConsumerWidget {
  const AmmunitionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Ammunition')),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add ammunition lot',
        onPressed: () => _editLot(context, db),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<AmmunitionLot>>(
        stream: db.watchAmmunitionLots(),
        builder: (context, snapshot) {
          final lots = snapshot.data ?? const <AmmunitionLot>[];
          if (lots.isEmpty) {
            return const OrdEmptyState(
              icon: Icons.inventory_2_outlined,
              title: 'No ammunition lots',
              body: 'Track acquired quantity and remaining stock. Range sessions deduct rounds automatically; deleting a session restores them.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            itemCount: lots.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final lot = lots[index];
              return OrdCard(
                onTap: () => _editLot(context, db, lot),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${lot.manufacturer} ${lot.product}', style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 4),
                          Text([lot.cartridge, if (lot.lotNumber != null) 'Lot ${lot.lotNumber}'].join(' · '), style: const TextStyle(color: OrdColors.textSecondary)),
                          if (lot.notes != null) Text(lot.notes!, style: const TextStyle(color: OrdColors.textMuted, fontSize: 12)),
                        ],
                      ),
                    ),
                    FutureBuilder<int>(
                      future: db.ammunitionRemaining(lot.id),
                      builder: (context, remaining) => Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${remaining.data ?? lot.quantity}', style: Theme.of(context).textTheme.headlineSmall),
                          Text('of ${lot.quantity} rounds', style: const TextStyle(fontSize: 11, color: OrdColors.textMuted)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _editLot(BuildContext context, AppDatabase db, [AmmunitionLot? existing]) async {
    final form = GlobalKey<FormState>();
    final cartridge = TextEditingController(text: existing?.cartridge ?? '');
    final manufacturer = TextEditingController(text: existing?.manufacturer ?? '');
    final product = TextEditingController(text: existing?.product ?? '');
    final lotNumber = TextEditingController(text: existing?.lotNumber ?? '');
    final quantity = TextEditingController(text: '${existing?.quantity ?? 0}');
    final acquired = TextEditingController(text: existing?.acquiredAt == null ? '' : ordDate(existing!.acquiredAt!));
    final notes = TextEditingController(text: existing?.notes ?? '');
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(existing == null ? 'Add ammunition lot' : 'Edit ammunition lot'),
        content: Form(
          key: form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                OrdFormField(controller: cartridge, label: 'Exact cartridge', validator: ordRequired),
                OrdFormField(controller: manufacturer, label: 'Manufacturer', validator: ordRequired),
                OrdFormField(controller: product, label: 'Product / loading', validator: ordRequired),
                OrdFormField(controller: lotNumber, label: 'Lot number (optional)'),
                OrdFormField(controller: quantity, label: 'Acquired quantity (rounds)', keyboardType: TextInputType.number, validator: ordNonNegativeInt),
                OrdFormField(controller: acquired, label: 'Acquired date (optional)', hint: 'yyyy-MM-dd', validator: _optionalDate),
                OrdFormField(controller: notes, label: 'Notes (optional)', maxLines: 2),
              ],
            ),
          ),
        ),
        actions: [
          if (existing != null)
            TextButton(
              onPressed: () async {
                await (db.delete(db.ammunitionLots)..where((t) => t.id.equals(existing.id))).go();
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Delete', style: TextStyle(color: OrdColors.danger)),
            ),
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (!form.currentState!.validate()) return;
              await db.into(db.ammunitionLots).insertOnConflictUpdate(
                    AmmunitionLotsCompanion.insert(
                      id: existing?.id ?? const Uuid().v4(),
                      cartridge: cartridge.text.trim(),
                      manufacturer: manufacturer.text.trim(),
                      product: product.text.trim(),
                      lotNumber: Value(ordBlankToNull(lotNumber.text)),
                      quantity: int.parse(quantity.text),
                      acquiredAt: Value(acquired.text.trim().isEmpty ? null : ordParseDate(acquired.text)),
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
    for (final controller in [cartridge, manufacturer, product, lotNumber, quantity, acquired, notes]) {
      controller.dispose();
    }
  }
}

String? _optionalDate(String? value) =>
    value == null || value.trim().isEmpty || ordParseDate(value) != null ? null : 'Use yyyy-MM-dd';
