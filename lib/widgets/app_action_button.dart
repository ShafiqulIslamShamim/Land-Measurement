import 'package:material_ui/material_ui.dart';

class AppActionButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final EdgeInsetsGeometry margin;

  const AppActionButton({
    Key? key,
    required this.icon,
    required this.onTap,
    this.tooltip,
    this.margin = const EdgeInsets.only(left: 8),
  }) : super(key: key);

  @override
  State<AppActionButton> createState() => _AppActionButtonState();
}

class _AppActionButtonState extends State<AppActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 90),
      reverseDuration: const Duration(milliseconds: 140),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.90).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Widget button = ScaleTransition(
      scale: _scaleAnimation,
      child: Material(
        color: colorScheme.surfaceContainerHighest,
        elevation: 3,
        shadowColor: colorScheme.shadow.withValues(alpha: 0.3),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTapDown: (_) => _controller.forward(),
          onTapUp: (_) {
            _controller.reverse();
            widget.onTap();
          },
          onTapCancel: () => _controller.reverse(),
          child: SizedBox(
            width: 36,
            height: 36,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Center(
                child: Icon(
                  widget.icon,
                  size: 20,
                  color: colorScheme.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      button = Tooltip(message: widget.tooltip!, child: button);
    }

    if (widget.margin != EdgeInsets.zero) {
      button = Padding(padding: widget.margin, child: button);
    }

    return button;
  }
}
