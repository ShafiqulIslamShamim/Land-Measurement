import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../widgets/custom_icons.dart';
import '../../widgets/nav_card.dart';
import 'rectangular_screen.dart';
import 'scalene_screen.dart';
import 'square_screen.dart';

class QuadrilateralMenuScreen extends StatelessWidget {
  const QuadrilateralMenuScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.quadrilateral,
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
              title: l10n.rectangular,
              icon: CustomIcons.quadrilateral(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RectangularScreen()),
                );
              },
            ),
            NavCard(
              title: l10n.square,
              icon: CustomIcons.quadrilateral(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SquareScreen()),
                );
              },
            ),
            NavCard(
              title: l10n.scalene,
              icon: CustomIcons.quadrilateral(),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ScaleneScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
