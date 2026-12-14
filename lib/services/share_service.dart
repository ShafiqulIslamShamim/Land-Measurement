import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../l10n/l10n_ext.dart';

class ShareService {
  static Future<void> shareAsText({
    required BuildContext context,
    required String title,
    required String content,
  }) async {
    final l10n = context.l10n;
    try {
      await Share.share(
        content,
        subject: l10n.share_subject(title),
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: content));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.result_copied_to_clipboard),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  static Future<void> shareAsTxtFile({
    required BuildContext context,
    required String title,
    required String content,
  }) async {
    final l10n = context.l10n;
    try {
      final tempDir = await getTemporaryDirectory();
      final cleanName = title.toLowerCase().replaceAll(RegExp(r'[^a-z0-9_]'), '_');
      final file = File('${tempDir.path}/${cleanName}_result.txt');
      await file.writeAsString(content);

      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'text/plain', name: '${cleanName}_result.txt')],
        subject: l10n.share_subject_file(title),
        text: l10n.share_file_text,
      );
    } catch (_) {
      await Clipboard.setData(ClipboardData(text: content));
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.file_share_failed_copied),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  static void showShareOptionsModal({
    required BuildContext context,
    required String title,
    required String content,
  }) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(top: BorderSide(color: colorScheme.outlineVariant, width: 1.5)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.share_result_options,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: colorScheme.onSurfaceVariant),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant, width: 1),
                ),
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.text_fields_rounded, color: colorScheme.primary, size: 20),
                  ),
                  title: Text(
                    l10n.share_as_text,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    l10n.share_as_text_sub,
                    style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    shareAsText(context: context, title: title, content: content);
                  },
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant, width: 1),
                ),
                child: ListTile(
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHigh,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.description_outlined, color: colorScheme.primary, size: 20),
                  ),
                  title: Text(
                    l10n.share_as_txt_file_option,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  subtitle: Text(
                    l10n.share_as_txt_file_sub,
                    style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    shareAsTxtFile(context: context, title: title, content: content);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
