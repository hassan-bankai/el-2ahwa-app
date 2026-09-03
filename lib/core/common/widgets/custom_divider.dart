import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qahwa/core/constant/app_spacing.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Colors.white54, thickness: 1)),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.x2),
          child: Text(
            'أو',
            style: GoogleFonts.ibmPlexSansArabic(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        const Expanded(child: Divider(color: Colors.white54, thickness: 1)),
      ],
    );
  }
}
