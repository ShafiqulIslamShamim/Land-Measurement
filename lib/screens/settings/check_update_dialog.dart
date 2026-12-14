import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../controllers/locale_controller.dart';
import '../../l10n/app_localizations_bn.dart';
import '../../l10n/app_localizations_en.dart';
import '../../l10n/l10n_ext.dart';
import '../../services/update_service.dart';
import 'settings_links.dart';

/// In-app Update dialog.
class CheckUpdateDialog extends StatefulWidget {
  final VoidCallback onDismiss;

  const CheckUpdateDialog({super.key, required this.onDismiss});

  @override
  State<CheckUpdateDialog> createState() => _CheckUpdateDialogState();
}

class _CheckUpdateDialogState extends State<CheckUpdateDialog> {
  bool isChecking = true;
  UpdateCheckResult? updateResult;

  @override
  void initState() {
    super.initState();
    _performUpdateCheck();
  }

  Future<void> _performUpdateCheck() async {
    setState(() {
      isChecking = true;
      updateResult = null;
    });

    final l10n = LocaleController().isBangla
        ? AppLocalizationsBn()
        : AppLocalizationsEn();
    final result = await UpdateService.checkForUpdate(l10n: l10n);

    if (mounted) {
      setState(() {
        isChecking = false;
        updateResult = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isChecking) ...[
              SizedBox(
                width: 48,
                height: 48,
                child: CircularProgressIndicator(
                  color: colorScheme.primary,
                  strokeWidth: 3.5,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.checking_for_updates,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.connecting_to_store,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ] else if (updateResult?.status == UpdateStatus.updateAvailable) ...[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.system_update_alt_rounded,
                  color: colorScheme.onPrimaryContainer,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.new_update_on_store(updateResult?.storeName ?? 'Store'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.version_available_on(updateResult?.latestVersion ?? '', updateResult?.storeName ?? 'the store'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.current_installed(updateResult?.currentVersion ?? '1.0.0', updateResult?.currentBuild ?? 1),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              if ((updateResult?.releaseNotes ?? '').isNotEmpty) ...[
                const SizedBox(height: 14),
                Container(
                  constraints: const BoxConstraints(maxHeight: 120),
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.whats_new,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          updateResult!.releaseNotes!,
                          style: TextStyle(
                            fontSize: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: widget.onDismiss,
                      child: Text(l10n.later),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(
                        l10n.update_on_store(updateResult?.storeName ?? 'Store'),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        final url = updateResult?.downloadUrl;
                        if (url != null) {
                          // Resolve the still-mounted context before dismissing.
                          unawaited(openUrl(context, url));
                        }
                        widget.onDismiss();
                      },
                    ),
                  ),
                ],
              ),
            ] else if (updateResult?.status == UpdateStatus.error) ...[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.errorContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.cloud_off_rounded,
                  color: colorScheme.onErrorContainer,
                  size: 30,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.update_check_failed,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                updateResult?.errorMessage ??
                    l10n.unable_to_contact_store(updateResult?.storeName ?? 'the app store'),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: widget.onDismiss,
                      child: Text(l10n.close),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: Text(l10n.retry),
                      onPressed: _performUpdateCheck,
                    ),
                  ),
                ],
              ),
            ] else ...[
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: colorScheme.primary,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.your_app_up_to_date,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.installed_version(
                  updateResult?.currentVersion ?? '1.0.0',
                  (updateResult?.currentBuild ?? 1).toString(),
                  updateResult?.storeName ?? 'app store',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: widget.onDismiss,
                  child: Text(l10n.awesome),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
