import 'package:drift/drift.dart';

/// Every stored fact must point back to a document the user (or a reviewer)
/// can open. Documents are facts about provenance, not copied content.
class SourceDocuments extends Table {
  TextColumn get id => text()();
  TextColumn get publisher => text()();
  TextColumn get title => text()();
  TextColumn get edition => text().nullable()();
  IntColumn get page => integer().nullable()();
  TextColumn get url => text()();
  DateTimeColumn get accessedAt => dateTime()();
  TextColumn get licenseStatus => text()();
  TextColumn get checksum => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Polymorphic provenance link: entityType is one of catalog_gun, cartridge,
/// bullet, powder, primer, case, test_barrel, load_series, user_recipe.
class ProvenanceLinks extends Table {
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get sourceId =>
      text().references(SourceDocuments, #id, onDelete: KeyAction.cascade)();
  TextColumn get fieldsCovered => text().nullable()();

  @override
  Set<Column> get primaryKey => {entityType, entityId, sourceId};
}

class CatalogGuns extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get model => text()();
  TextColumn get category => text()();
  TextColumn get cartridge => text()();
  TextColumn get action => text()();
  RealColumn get barrelLengthMm => real().nullable()();
  RealColumn get overallLengthMm => real().nullable()();
  RealColumn get weightG => real().nullable()();
  IntColumn get capacity => integer().nullable()();
  TextColumn get countryOfOrigin => text().nullable()();
  IntColumn get yearIntroduced => integer().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Cartridges extends Table {
  TextColumn get id => text()();
  TextColumn get designation => text()();
  RealColumn get bulletDiameterMm => real().nullable()();
  RealColumn get caseLengthMm => real().nullable()();
  RealColumn get maxOalMm => real().nullable()();
  IntColumn get maxPressurePsi => integer().nullable()();
  TextColumn get standardBody => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Bullets extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get name => text()();
  RealColumn get diameterIn => real().nullable()();
  RealColumn get weightGr => real().nullable()();
  TextColumn get bulletType => text().nullable()();
  RealColumn get bcG1 => real().nullable()();
  RealColumn get bcG7 => real().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Powders extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get name => text()();
  TextColumn get powderType => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Primers extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get name => text()();
  TextColumn get primerType => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class Cases extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get name => text()();
  TextColumn get cartridge => text()();
  TextColumn get material => text().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TestBarrels extends Table {
  TextColumn get id => text()();
  TextColumn get cartridge => text()();
  RealColumn get barrelLengthIn => real()();
  RealColumn get twistIn => real().nullable()();
  TextColumn get twistDirection => text().nullable()();
  IntColumn get grooveCount => integer().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// A load series is always published data tied to one source document.
/// Points are stored verbatim; the app never interpolates between them.
class LoadSeries extends Table {
  TextColumn get id => text()();
  TextColumn get cartridge => text()();
  TextColumn get bulletId => text().nullable()();
  TextColumn get powderId => text().nullable()();
  TextColumn get primerId => text().nullable()();
  TextColumn get caseId => text().nullable()();
  TextColumn get testBarrelId => text().nullable()();
  RealColumn get overallLengthIn => real().nullable()();
  TextColumn get sourceId =>
      text().references(SourceDocuments, #id, onDelete: KeyAction.restrict)();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class LoadPoints extends Table {
  TextColumn get id => text()();
  TextColumn get seriesId =>
      text().references(LoadSeries, #id, onDelete: KeyAction.cascade)();
  TextColumn get pointKind => text()();
  RealColumn get chargeGr => real()();
  IntColumn get velocityFps => integer().nullable()();
  IntColumn get pressurePsi => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// User-authored recipes are deliberately isolated from published load data.
/// sourceType and sourceNote are mandatory; they never feed recommendations.
class UserRecipes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get cartridge => text()();
  TextColumn get bulletId => text().nullable()();
  TextColumn get powderId => text().nullable()();
  TextColumn get primerId => text().nullable()();
  TextColumn get caseId => text().nullable()();
  TextColumn get referenceSeriesId => text()
      .nullable()
      .references(LoadSeries, #id, onDelete: KeyAction.setNull)();
  RealColumn get coalIn => real().nullable()();
  RealColumn get chargeGr => real()();
  TextColumn get sourceType => text()();
  TextColumn get sourceNote => text()();
  TextColumn get status => text()();
  DateTimeColumn get disclaimerAckedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class RecipeRevisions extends Table {
  TextColumn get id => text()();
  TextColumn get recipeId =>
      text().references(UserRecipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get revision => integer()();
  TextColumn get snapshotJson => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class ValidationFlags extends Table {
  TextColumn get id => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get severity => text()();
  TextColumn get code => text()();
  TextColumn get message => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get resolvedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

class Firearms extends Table {
  TextColumn get id => text()();
  TextColumn get manufacturer => text()();
  TextColumn get model => text()();
  TextColumn get chambering => text()();
  IntColumn get baseRoundCount => integer().withDefault(const Constant(0))();
  TextColumn get serialNumber => text().nullable()();
  DateTimeColumn get acquiredAt => dateTime().nullable()();
  RealColumn get barrelLengthMm => real().nullable()();
  RealColumn get overallLengthMm => real().nullable()();
  RealColumn get weightG => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class FirearmAccessories extends Table {
  TextColumn get id => text()();
  TextColumn get firearmId =>
      text().references(Firearms, #id, onDelete: KeyAction.cascade)();
  TextColumn get name => text()();
  TextColumn get category => text()();
  DateTimeColumn get installedAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class MaintenanceRecords extends Table {
  TextColumn get id => text()();
  TextColumn get firearmId =>
      text().references(Firearms, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get performedAt => dateTime()();
  TextColumn get kind => text()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class AmmunitionLots extends Table {
  TextColumn get id => text()();
  TextColumn get cartridge => text()();
  TextColumn get manufacturer => text()();
  TextColumn get product => text()();
  TextColumn get lotNumber => text().nullable()();
  IntColumn get quantity => integer()();
  DateTimeColumn get acquiredAt => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class RangeSessions extends Table {
  TextColumn get id => text()();
  DateTimeColumn get occurredAt => dateTime()();
  TextColumn get firearmId =>
      text().references(Firearms, #id, onDelete: KeyAction.cascade)();
  TextColumn get ammunitionLotId => text()
      .nullable()
      .references(AmmunitionLots, #id, onDelete: KeyAction.setNull)();
  TextColumn get userRecipeId => text()
      .nullable()
      .references(UserRecipes, #id, onDelete: KeyAction.setNull)();
  RealColumn get distanceM => real().nullable()();
  TextColumn get conditions => text().nullable()();
  IntColumn get rounds => integer()();
  RealColumn get observedMoaCorrection => real().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class RangeGroups extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(RangeSessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get groupIndex => integer()();
  IntColumn get shots => integer()();
  RealColumn get sizeMm => real().nullable()();
  RealColumn get poiXMm => real().nullable()();
  RealColumn get poiYMm => real().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
