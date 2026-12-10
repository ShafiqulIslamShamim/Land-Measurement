import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n_ext.dart';

/// News and updates dialog.
class NewsUpdatesDialog extends StatelessWidget {
  final VoidCallback onDismiss;
  final VoidCallback onFacebookClick;
  final VoidCallback onGithubClick;

  const NewsUpdatesDialog({
    super.key,
    required this.onDismiss,
    required this.onFacebookClick,
    required this.onGithubClick,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.campaign, color: colorScheme.primary, size: 40),
            const SizedBox(height: 12),
            Text(
              l10n.news_and_updates,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.follow_community,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.public, color: colorScheme.primary),
              title: Text(l10n.facebook_channel),
              subtitle: Text(l10n.join_community_group),
              onTap: onFacebookClick,
            ),
            ListTile(
              leading: Icon(Icons.code, color: colorScheme.primary),
              title: Text(l10n.github_developer_profile),
              subtitle: Text(l10n.check_open_source),
              onTap: onGithubClick,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onDismiss,
                child: Text(l10n.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
