import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CustomCard extends StatefulWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final bool enableHover;

  const CustomCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
    this.enableHover = true,
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _elevationAnimation;
  late Animation<double> _scaleAnimation;
  // Track hover state for potential future use
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.shortAnimation,
      vsync: this,
    );
    _elevationAnimation = Tween<double>(
      begin: widget.elevation ?? 2.0,
      end: (widget.elevation ?? 2.0) + 4.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleHover(bool isHovered) {
    if (widget.enableHover && widget.onTap != null) {
      setState(() {
        _isHovered = isHovered;
      });
      if (isHovered) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget card = AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Card(
            elevation: _elevationAnimation.value,
            color: widget.backgroundColor ?? theme.cardColor,
            shape: RoundedRectangleBorder(
              borderRadius: widget.borderRadius ?? 
                  BorderRadius.circular(AppConstants.mdRadius),
            ),
            child: Container(
              padding: widget.padding ?? const EdgeInsets.all(AppConstants.mdSpacing),
              child: widget.child,
            ),
          ),
        );
      },
    );

    if (widget.onTap != null) {
      card = InkWell(
        onTap: widget.onTap,
        onHover: _handleHover,
        borderRadius: widget.borderRadius ?? 
            BorderRadius.circular(AppConstants.mdRadius),
        child: card,
      );
    }

    if (widget.margin != null) {
      card = Container(
        margin: widget.margin,
        child: card,
      );
    }

    return card;
  }
} 