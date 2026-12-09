import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/bootstrap.dart';
import '../../core/db/database_provider.dart';
import '../../core/theme/ord_tokens.dart';
import '../../core/widgets/ord_button.dart';

const String kDisclaimerVersion = '1';

final disclaimerAcceptedProvider = StateProvider<bool>(
  (ref) => ref.watch(bootstrapProvider).disclaimerAccepted,
);

class DisclaimerPage extends ConsumerStatefulWidget {
  const DisclaimerPage({super.key, this.gate = true});

  final bool gate;

  @override
  ConsumerState<DisclaimerPage> createState() => _DisclaimerPageState();
}

class _DisclaimerPageState extends ConsumerState<DisclaimerPage> {
  bool _checked = false;

  Future<void> _accept() async {
    final db = ref.read(databaseProvider);
    await db.setMetaValue('disclaimer_ack_version', kDisclaimerVersion);
    if (!mounted) return;
    ref.read(disclaimerAcceptedProvider.notifier).state = true;
  }

  @override
  Widget build(BuildContext context) {
    final body = ListView(
      padding: const EdgeInsets.fromLTRB(
        OrdSpace.xl,
        OrdSpace.lg,
        OrdSpace.xl,
        OrdSpace.xxl,
      ),
      children: [
        if (widget.gate) ...[
          const SizedBox(height: OrdSpace.xl),
          Text(
            'ORDNANCE',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: OrdColors.copper,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: OrdSpace.sm),
          Text(
            'Before you start',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: OrdSpace.lg),
        ],
        const _DisclaimerBody(),
        if (widget.gate) ...[
          const SizedBox(height: OrdSpace.xl),
          CheckboxListTile(
            value: _checked,
            onChanged: (value) => setState(() => _checked = value ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            activeColor: OrdColors.copper,
            title: const Text(
              'I have read and understand this safety notice.',
              style: TextStyle(fontSize: 14),
            ),
          ),
          const SizedBox(height: OrdSpace.sm),
          OrdButton(
            label: 'Continue',
            icon: Icons.arrow_forward,
            onPressed: _checked ? _accept : null,
          ),
        ],
      ],
    );

    if (!widget.gate) {
      return Scaffold(
        appBar: AppBar(title: const Text('Safety notice')),
        body: body,
      );
    }
    return Scaffold(body: SafeArea(child: body));
  }
}

class _DisclaimerBody extends StatelessWidget {
  const _DisclaimerBody();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final muted = text.bodyMedium?.copyWith(
      color: OrdColors.textSecondary,
      height: 1.55,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ordnance is a reference and record-keeping tool for lawful firearm '
          'owners. It is not a substitute for a current published reloading '
          'manual, manufacturer instructions, or qualified instruction.',
          style: muted,
        ),
        const SizedBox(height: OrdSpace.lg),
        _Section(
          title: 'Reloading is dangerous',
          body:
              'Powder charges, seating depth and component combinations can '
              'produce dangerous pressures. Always start at the published '
              'starting charge, work up in the steps the manual specifies, and '
              'stop at the published maximum. Never interpolate a charge, and '
              'never substitute components without a source that covers the '
              'exact combination.',
        ),
        _Section(
          title: 'Verify every value',
          body:
              'Published data in this app is limited to facts that can be '
              'traced to a named document. Cartridge designations are not '
              'interchangeable: .223 Remington is not 5.56 NATO, and .308 '
              'Winchester is not 7.62 NATO. Confirm the exact chambering and '
              'the current edition of the source before loading.',
        ),
        _Section(
          title: 'Your data stays here',
          body:
              'The app works offline. Your armory, range log and recipes are '
              'stored in a local database; there is no account and no cloud '
              'sync. You are responsible for exporting and backing up anything '
              'you cannot afford to lose.',
        ),
        _Section(
          title: 'Published data and permission',
          body:
              'Load data is never reproduced from a manual that prohibits '
              'third-party use. Where data is shown, it links to its source '
              'and records the edition and page. User-authored recipes are '
              'kept separate from published data and are never recommended by '
              'the app.',
        ),
        _Section(
          title: 'No legal advice',
          body:
              'Firearm ownership, storage, transport and reloading are '
              'regulated differently in every jurisdiction. You are '
              'responsible for knowing and following the law where you live.',
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: OrdSpace.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: OrdSpace.xs),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: OrdColors.textSecondary,
                  height: 1.55,
                ),
          ),
        ],
      ),
    );
  }
}
