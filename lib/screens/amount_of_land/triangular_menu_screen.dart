import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../widgets/custom_icons.dart';
import '../../widgets/nav_card.dart';
import 'height_based_screen.dart';
import 'side_based_screen.dart';

class TriangularMenuScreen extends StatelessWidget {
  const TriangularMenuScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.triangular,
          style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            NavCard(
              title: l10n.side_based,
              icon: CustomIcons.triangular(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SideBasedScreen()),
                );
              },
            ),
            NavCard(
              title: l10n.height_based,
              icon: CustomIcons.triangular(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HeightBasedScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
