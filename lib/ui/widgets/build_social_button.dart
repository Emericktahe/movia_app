import 'package:flutter/material.dart';
import 'package:moviea_app/ui/common/app_colors.dart';

class BuildSocialButton extends StatelessWidget {
  final String assetPath;
  // final String platform;
  const BuildSocialButton({
    super.key,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: kcDarkGreyColor.withOpacity(0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // Action de connexion pour $platform
          },
          child: Center(
            child: Image.asset(
              assetPath,
              width: 32,
              height: 32,
            ),
          ),
        ),
      ),
    );
  }
}
