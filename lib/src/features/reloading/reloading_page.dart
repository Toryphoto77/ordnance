import 'package:drift/drift.dart' show OrderingTerm;
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class ReloadingPage extends ConsumerWidget {
  const ReloadingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => context.push('/reloading/recipe/edit'),
          icon: const Icon(Icons.add),
          label: const Text('User recipe'),
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              const TabBar(tabs: [Tab(text: 'Published reference'), Tab(text: 'User recipes')]),
              Expanded(
                child: TabBarView(
                  children: [
                    _PublishedLoads(db: db),
                    _UserRecipes(db: db),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PublishedLoads extends StatelessWidget {
  const _PublishedLoads({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<LoadSery>>(
      stream: (db.select(db.loadSeries)..orderBy([(t) => OrderingTerm(expression: t.cartridge)])).watch(),
      builder: (context, snapshot) {
        final rows = snapshot.data ?? const <LoadSery>[];
        if (rows.isEmpty) {
          return const OrdEmptyState(
            icon: Icons.menu_book_outlined,
            title: 'No published load data',
            body: 'No licensed published load charges are bundled. Empty is correct: the app never invents loads or substitutes a closest match.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) => _PublishedCard(db: db, series: rows[index]),
        );
      },
    );
  }
}

class _PublishedCard extends StatelessWidget {
  const _PublishedCard({required this.db, required this.series});

  final AppDatabase db;
  final LoadSery series;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Object?>>(
      future: Future.wait([
        (db.select(db.loadPoints)
              ..where((t) => t.seriesId.equals(series.id))
              ..orderBy([(t) => OrderingTerm(expression: t.chargeGr)]))
            .get(),
        (db.select(db.sourceDocuments)..where((t) => t.id.equals(series.sourceId))).getSingleOrNull(),
      ]),
      builder: (context, snapshot) {
        final points = snapshot.data?[0] as List<LoadPoint>? ?? const [];
        final source = snapshot.data?[1] as SourceDocument?;
        return OrdCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(series.cartridge, style: Theme.of(context).textTheme.titleMedium),
              Text(series.id, style: const TextStyle(fontSize: 11, color: OrdColors.textMuted)),
              if (series.overallLengthIn != null) Text('COAL ${series.overallLengthIn} in'),
              const Divider(height: 20),
              if (points.isEmpty) const Text('No published points', style: TextStyle(color: OrdColors.textMuted)),
              ...points.map((point) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        SizedBox(width: 60, child: Text(point.pointKind.toUpperCase(), style: const TextStyle(fontSize: 11, color: OrdColors.copper))),
                        Text('${point.chargeGr} gr'),
                        const Spacer(),
                        Text(point.velocityFps == null ? '—' : '${point.velocityFps} fps'),
                      ],
                    ),
                  )),
              if (source != null) ...[
                const Divider(height: 20),
                Text('${source.publisher} — ${source.title}', style: const TextStyle(fontSize: 12, color: OrdColors.textSecondary)),
                InkWell(
                  onTap: () => launchUrl(Uri.parse(source.url), mode: LaunchMode.externalApplication),
                  child: Text(source.url, style: const TextStyle(color: OrdColors.copper, fontSize: 12)),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _UserRecipes extends StatelessWidget {
  const _UserRecipes({required this.db});

  final AppDatabase db;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<UserRecipe>>(
      stream: db.watchUserRecipes(),
      builder: (context, snapshot) {
        final rows = snapshot.data ?? const <UserRecipe>[];
        if (rows.isEmpty) {
          return const OrdEmptyState(
            icon: Icons.note_add_outlined,
            title: 'No user recipes',
            body: 'Record your own sourced data with a safety acknowledgement. User recipes are never presented as recommendations.',
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: rows.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final recipe = rows[index];
            return OrdCard(
              onTap: () => context.push('/reloading/recipe/${recipe.id}'),
              child: Row(
                children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(recipe.name, style: Theme.of(context).textTheme.titleMedium),
                    Text(recipe.cartridge, style: const TextStyle(color: OrdColors.textSecondary)),
                    Text('Source: ${recipe.sourceType}', style: const TextStyle(fontSize: 11, color: OrdColors.textMuted)),
                  ])),
                  Text('${recipe.chargeGr} gr', style: Theme.of(context).textTheme.titleLarge),
                  const Icon(Icons.chevron_right, color: OrdColors.textMuted),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
