import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap.dart';
import 'units.dart';

/// Current display system. Writes also persist to AppMeta so the choice
/// survives a restart; storage itself stays metric.
final unitSystemProvider = StateProvider<UnitSystem>(
  (ref) => ref.watch(bootstrapProvider).units,
);
