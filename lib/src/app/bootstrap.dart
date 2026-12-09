import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/units/units.dart';

class BootstrapState {
  const BootstrapState({
    required this.disclaimerAccepted,
    required this.units,
    this.seedError,
  });

  final bool disclaimerAccepted;
  final UnitSystem units;
  final String? seedError;
}

/// Injected by main() after the database and seed pipeline have run.
final bootstrapProvider = Provider<BootstrapState>(
  (ref) => throw UnimplementedError('bootstrapProvider must be overridden'),
);
