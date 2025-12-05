import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../data/models/local_hero_post.dart';
import '../../../providers/hero_provider.dart';
import '../../../providers/auth_provider.dart';
import '../../../core/constants/app_colors.dart';

class SaluteButton extends StatefulWidget {
  final LocalHeroPost post;
  final String currentUserId;
  final String currentUserName;

  const SaluteButton({
    super.key,
    required this.post,
    required this.currentUserId,
    required this.currentUserName,
  });

  @override
  State<SaluteButton> createState() => _SaluteButtonState();
}

class _SaluteButtonState extends State<SaluteButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isAnimating = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 220),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasSaluted = widget.post.isSalutedBy(widget.currentUserId);

    final iconColor =
        hasSaluted ? AppColors.primaryTeal : Colors.grey[600];

    return InkWell(
      onTap: () => _handleTap(hasSaluted),
      borderRadius: BorderRadius.circular(20),
      child: Row(
        children: [
          ScaleTransition(
            scale: _scaleAnimation,
            child: Icon(
              hasSaluted ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
              size: 24,
              color: iconColor,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.post.salutes}',
            style: GoogleFonts.openSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleTap(bool hadSalutedBefore) async {
    if (_isAnimating) return;

    setState(() {
      _isAnimating = true;
    });

    await _animationController.forward();
    await _animationController.reverse();

    if (!mounted) return;

    // Tell provider to toggle
    await context.read<HeroProvider>().toggleSalute(
          widget.post.id,
          widget.currentUserId,
          widget.currentUserName,
        );

    if (!mounted) return;

    final auth = context.read<AuthProvider>();

    if (auth.currentUser != null) {
      if (!hadSalutedBefore) {
        auth.incrementSalutesGiven(context);
      } else {
        auth.decrementSalutesGiven();
      }
    }

    // Show Snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          hadSalutedBefore ? 'You removed your respect.' : 'You gave respect!',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );

    if (mounted) {
      setState(() {
        _isAnimating = false;
      });
    }
  }
}