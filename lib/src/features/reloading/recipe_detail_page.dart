import 'package:drift/drift.dart' hide Column;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:firearms_catalog/src/core/widgets/ord_section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import 'recipe_service.dart';

class RecipeDetailPage extends ConsumerWidget {
  const RecipeDetailPage({super.key, required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return StreamBuilder<UserRecipe?>(
      stream: (db.select(db.userRecipes)..where((t) => t.id.equals(recipeId))).watchSingleOrNull(),
      builder: (context, snapshot) {
        final recipe = snapshot.data;
        if (recipe == null) return const Scaffold(body: Center(child: Text('Recipe not found')));
        return Scaffold(
          appBar: AppBar(
            title: Text(recipe.name),
            actions: [
              IconButton(tooltip: 'Edit recipe', icon: const Icon(Icons.edit_outlined), onPressed: () => context.push('/reloading/recipe/edit', extra: recipe)),
              IconButton(tooltip: 'Delete recipe', icon: const Icon(Icons.delete_outline), onPressed: () => _delete(context, db, recipe)),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              OrdCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recipe.cartridge, style: Theme.of(context).textTheme.titleMedium),
                    Text('${recipe.chargeGr} gr', style: Theme.of(context).textTheme.headlineMedium),
                    if (recipe.coalIn != null) Text('COAL ${recipe.coalIn} in'),
                    const Divider(height: 24),
                    Text('Source type: ${recipe.sourceType}'),
                    const SizedBox(height: 4),
                    Text(recipe.sourceNote, style: const TextStyle(color: OrdColors.textSecondary)),
                    const SizedBox(height: 8),
                    Text('Safety acknowledged ${ordDate(recipe.disclaimerAckedAt)}', style: const TextStyle(fontSize: 12, color: OrdColors.textMuted)),
                  ],
                ),
              ),
              if (recipe.referenceSeriesId != null) _Reference(recipe: recipe, db: db),
              StreamBuilder<List<ValidationFlag>>(
                stream: (db.select(db.validationFlags)
                      ..where((t) => t.entityType.equals('user_recipe') & t.entityId.equals(recipe.id) & t.resolvedAt.isNull()))
                    .watch(),
                builder: (context, flags) => Column(
                  children: (flags.data ?? const <ValidationFlag>[]).map((flag) => Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: OrdCard(highlight: true, child: Text(flag.message, style: const TextStyle(color: OrdColors.warning))),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 24),
              const OrdSectionHeader(title: 'Revision history', caption: 'Every save creates an immutable snapshot'),
              StreamBuilder<List<RecipeRevision>>(
                stream: (db.select(db.recipeRevisions)
                      ..where((t) => t.recipeId.equals(recipe.id))
                      ..orderBy([(t) => OrderingTerm(expression: t.revision, mode: OrderingMode.desc)]))
                    .watch(),
                builder: (context, revisions) {
                  final rows = revisions.data ?? const <RecipeRevision>[];
                  return OrdCard(
                    padding: EdgeInsets.zero,
                    child: rows.isEmpty
                        ? const Padding(padding: EdgeInsets.all(16), child: Text('No revisions'))
                        : Column(children: rows.map((row) => ListTile(
                            dense: true,
                            title: Text('Revision ${row.revision}'),
                            subtitle: Text([ordDate(row.createdAt), if (row.note != null) row.note!].join(' · ')),
                          )).toList()),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _delete(BuildContext context, AppDatabase db, UserRecipe recipe) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete user recipe?'),
        content: const Text('Its revision history will be deleted. Existing range sessions remain, with the recipe reference cleared.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed == true) {
      await RecipeService(db).deleteRecipe(recipe.id);
      if (context.mounted) context.pop();
    }
  }
}

class _Reference extends StatelessWidget {
  const _Reference({required this.recipe, required this.db});

  final UserRecipe recipe;
  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Object?>>(
      future: Future.wait([
        (db.select(db.loadSeries)..where((t) => t.id.equals(recipe.referenceSeriesId!))).getSingleOrNull(),
        (db.select(db.loadPoints)..where((t) => t.seriesId.equals(recipe.referenceSeriesId!))).get(),
      ]),
      builder: (context, snapshot) {
        final series = snapshot.data?[0] as LoadSery?;
        final points = snapshot.data?[1] as List<LoadPoint>? ?? const [];
        if (series == null) return const OrdCard(child: Text('Reference series unavailable'));
        return FutureBuilder<SourceDocument?>(
          future: (db.select(db.sourceDocuments)..where((t) => t.id.equals(series.sourceId))).getSingleOrNull(),
          builder: (context, sourceSnapshot) {
            final source = sourceSnapshot.data;
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: OrdCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('EXACT PUBLISHED REFERENCE', style: TextStyle(fontSize: 10, color: OrdColors.copper)),
                    Text('${series.cartridge} · ${series.id}'),
                    ...points.map((point) => Text('${point.pointKind.toUpperCase()}  ${point.chargeGr} gr${point.velocityFps == null ? '' : ' · ${point.velocityFps} fps'}')),
                    if (source != null) ...[
                      const SizedBox(height: 8),
                      Text('${source.publisher} — ${source.title}', style: const TextStyle(fontSize: 12, color: OrdColors.textSecondary)),
                      InkWell(onTap: () => launchUrl(Uri.parse(source.url), mode: LaunchMode.externalApplication), child: Text(source.url, style: const TextStyle(color: OrdColors.copper, fontSize: 12))),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
