import 'dart:convert';
import 'dart:io';

import 'package:firearms_catalog/src/core/db/database_provider.dart';
import 'package:firearms_catalog/src/core/services/backup_service.dart';
import 'package:firearms_catalog/src/core/services/export_service.dart';
import 'package:firearms_catalog/src/core/theme/ord_tokens.dart';
import 'package:firearms_catalog/src/core/widgets/ord_button.dart';
import 'package:firearms_catalog/src/core/widgets/ord_card.dart';
import 'package:firearms_catalog/src/core/widgets/ord_form.dart';
import 'package:firearms_catalog/src/core/widgets/ord_section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  final _restoreText = TextEditingController();
  bool _busy = false;

  Future<XFile> _exportFile(String name, List<int> bytes, String mimeType) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$name');
    await file.writeAsBytes(bytes, flush: true);
    return XFile(file.path, mimeType: mimeType, name: name);
  }

  @override
  void dispose() {
    _restoreText.dispose();
    super.dispose();
  }

  Future<void> _perform(Future<void> Function() action, String success) async {
    setState(() => _busy = true);
    try {
      await action();
      if (mounted && success.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(success)));
      }
    } on Object catch (error) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$error')));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareJson() => _perform(() async {
        final json = await BackupService(ref.read(databaseProvider)).exportJson();
        final file = await _exportFile(
          'ordnance-backup-${ordDate(DateTime.now())}.json',
          utf8.encode(json),
          'application/json',
        );
        await SharePlus.instance.share(ShareParams(files: [file], subject: 'Ordnance full backup'));
      }, '');

  Future<void> _copyJson() => _perform(() async {
        final json = await BackupService(ref.read(databaseProvider)).exportJson();
        await Clipboard.setData(ClipboardData(text: json));
      }, 'Full backup JSON copied.');

  Future<void> _chooseCsv() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Share CSV'),
        children: [
          ['firearms', 'Firearms'],
          ['ammunition', 'Ammunition'],
          ['range_sessions', 'Range sessions'],
          ['range_groups', 'Range groups'],
          ['recipes', 'User recipes'],
        ].map((entry) => SimpleDialogOption(
          onPressed: () => Navigator.pop(dialogContext, entry[0]),
          child: Text(entry[1]),
        )).toList(),
      ),
    );
    if (choice == null || !mounted) return;
    await _perform(() async {
      final csv = await ExportService(ref.read(databaseProvider)).allCsv();
      final file = await _exportFile(
        'ordnance-$choice-${ordDate(DateTime.now())}.csv',
        utf8.encode(csv[choice]!),
        'text/csv',
      );
      await SharePlus.instance.share(ShareParams(files: [file], subject: 'Ordnance $choice'));
    }, '');
  }

  Future<void> _sharePdf() => _perform(() async {
        final bytes = await ExportService(ref.read(databaseProvider)).buildPdfSummary();
        final file = await _exportFile(
          'ordnance-summary-${ordDate(DateTime.now())}.pdf',
          bytes,
          'application/pdf',
        );
        await SharePlus.instance.share(ShareParams(files: [file], subject: 'Ordnance records summary'));
      }, '');

  Future<void> _confirmRestore() async {
    if (_restoreText.text.trim().isEmpty) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Replace all local data?'),
        content: const Text('A full restore replaces every user and published reference table. The entire backup is parsed and validated before any existing row is replaced.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Full restore')),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _perform(() async {
      await BackupService(ref.read(databaseProvider)).restoreJson(_restoreText.text);
      _restoreText.clear();
    }, 'Full backup restored.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & export')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const OrdSectionHeader(title: 'Full backup', caption: 'ordnance-backup · version 1 · all local and reference tables'),
          OrdCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('The JSON includes exact published references, recipe links and revisions so foreign keys can be restored.'),
              const SizedBox(height: 16),
              OrdButton(label: 'Share full JSON backup', icon: Icons.share_outlined, onPressed: _busy ? null : _shareJson),
              const SizedBox(height: 8),
              OrdButton(label: 'Copy full JSON backup', icon: Icons.copy_outlined, variant: OrdButtonVariant.secondary, onPressed: _busy ? null : _copyJson),
            ]),
          ),
          const SizedBox(height: 24),
          const OrdSectionHeader(title: 'Readable exports', caption: 'CSV records and a PDF summary; never loading advice'),
          OrdCard(
            child: Column(children: [
              OrdButton(label: 'Choose CSV to share', icon: Icons.table_view_outlined, onPressed: _busy ? null : _chooseCsv),
              const SizedBox(height: 8),
              OrdButton(label: 'Share PDF records summary', icon: Icons.picture_as_pdf_outlined, variant: OrdButtonVariant.secondary, onPressed: _busy ? null : _sharePdf),
            ]),
          ),
          const SizedBox(height: 24),
          const OrdSectionHeader(title: 'Full restore', caption: 'Paste a complete version 1 JSON backup'),
          OrdFormField(controller: _restoreText, label: 'Backup JSON', maxLines: 8),
          OrdButton(label: 'Validate and replace all data', icon: Icons.restore, variant: OrdButtonVariant.danger, onPressed: _busy ? null : _confirmRestore),
          const SizedBox(height: 16),
          const Text('Invalid JSON, missing tables, invalid types or unresolved references leave the existing database untouched.', style: TextStyle(fontSize: 12, color: OrdColors.textMuted, height: 1.5)),
        ],
      ),
    );
  }
}
