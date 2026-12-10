import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:firearms_catalog/src/core/db/app_database.dart';
import 'package:uuid/uuid.dart';

import 'recipe_safety.dart';

class RecipeService {
  const RecipeService(this._db);

  final AppDatabase _db;

  Future<RecipeSafetyResult> saveRecipe(UserRecipe recipe, {String? note}) async {
    final referenceId = recipe.referenceSeriesId;
    final series = referenceId == null
        ? null
        : await (_db.select(_db.loadSeries)..where((t) => t.id.equals(referenceId))).getSingleOrNull();
    final points = referenceId == null
        ? const <LoadPoint>[]
        : await (_db.select(_db.loadPoints)..where((t) => t.seriesId.equals(referenceId))).get();
    final result = RecipeSafety.validate(
      recipe: recipe,
      referenceSeries: series,
      points: points,
    );

    await _db.transaction(() async {
      await _db.into(_db.userRecipes).insertOnConflictUpdate(recipe.toCompanion(false));
      final latest = await (_db.select(_db.recipeRevisions)
            ..where((t) => t.recipeId.equals(recipe.id))
            ..orderBy([(t) => OrderingTerm(expression: t.revision, mode: OrderingMode.desc)])
            ..limit(1))
          .getSingleOrNull();
      await _db.into(_db.recipeRevisions).insert(
            RecipeRevisionsCompanion.insert(
              id: const Uuid().v4(),
              recipeId: recipe.id,
              revision: (latest?.revision ?? 0) + 1,
              snapshotJson: jsonEncode(recipe.toJson()),
              note: Value(note),
              createdAt: DateTime.now().toUtc(),
            ),
          );
      await (_db.update(_db.validationFlags)
            ..where((t) =>
                t.entityType.equals('user_recipe') &
                t.entityId.equals(recipe.id) &
                t.code.equals('below_start') &
                t.resolvedAt.isNull()))
          .write(ValidationFlagsCompanion(resolvedAt: Value(DateTime.now().toUtc())));
      if (result.warning != null) {
        await _db.into(_db.validationFlags).insert(
              ValidationFlagsCompanion.insert(
                id: const Uuid().v4(),
                entityType: 'user_recipe',
                entityId: recipe.id,
                severity: 'warning',
                code: 'below_start',
                message: result.warning!,
                createdAt: DateTime.now().toUtc(),
              ),
            );
      }
    });
    return result;
  }

  Future<void> deleteRecipe(String id) => _db.transaction(() async {
        await (_db.delete(_db.userRecipes)..where((t) => t.id.equals(id))).go();
        await (_db.delete(_db.validationFlags)
              ..where((t) => t.entityType.equals('user_recipe') & t.entityId.equals(id)))
            .go();
      });
}
