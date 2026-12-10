import 'package:firearms_catalog/src/core/db/app_database.dart';

class RecipeValidationException implements Exception {
  const RecipeValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class RecipeSafetyResult {
  const RecipeSafetyResult({this.warning});

  final String? warning;
}

abstract final class RecipeSafety {
  static RecipeSafetyResult validate({
    required UserRecipe recipe,
    LoadSery? referenceSeries,
    List<LoadPoint> points = const [],
  }) {
    if (recipe.sourceType.trim().isEmpty || recipe.sourceNote.trim().isEmpty) {
      throw const RecipeValidationException('Source type and source note are required.');
    }
    if (!recipe.chargeGr.isFinite || recipe.chargeGr <= 0) {
      throw const RecipeValidationException('Charge must be a positive number of grains.');
    }
    final referenceId = recipe.referenceSeriesId;
    if (referenceId == null) return const RecipeSafetyResult();
    if (referenceSeries == null || referenceSeries.id != referenceId) {
      throw const RecipeValidationException('The exact reference series could not be resolved.');
    }
    if (referenceSeries.cartridge != recipe.cartridge) {
      throw const RecipeValidationException('The recipe and reference series cartridges must match exactly.');
    }
    final exactPoints = points.where((point) => point.seriesId == referenceId);
    LoadPoint? start;
    LoadPoint? max;
    for (final point in exactPoints) {
      if (point.pointKind == 'start') start = point;
      if (point.pointKind == 'max') max = point;
    }
    if (max != null && recipe.chargeGr > max.chargeGr) {
      throw RecipeValidationException(
        'Charge exceeds the exact published MAX of ${max.chargeGr} gr. Save blocked.',
      );
    }
    if (start != null && recipe.chargeGr < start.chargeGr) {
      return RecipeSafetyResult(
        warning: 'Charge is below the exact published START of ${start.chargeGr} gr.',
      );
    }
    return const RecipeSafetyResult();
  }
}
