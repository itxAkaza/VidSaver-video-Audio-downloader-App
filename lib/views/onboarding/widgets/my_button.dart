import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vidsaver/res/Color/app_colors.dart';

class MyButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double height;
  final double width;
  final bool isHome;
  final bool isLoading;

  const MyButton({
    super.key,
    required this.label,
    required this.onTap,
    this.height=43,
    this.width=300,
    this.isHome=false,
    this.isLoading=false
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),

        child: Container(
          height: height,
          width: width,

          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),

          decoration: BoxDecoration(
            color: isHome? AppColors.homeButtonColor : AppColors.ButtonColor,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Center(
            child: isLoading ?

            Shimmer.fromColors(
              baseColor: Colors.white.withOpacity(0.3), // Semi-transparent white
              highlightColor: Colors.white.withOpacity(0.8),
              child: FittedBox(
                fit: BoxFit.contain,
                child: Text(
                    "Searching...",
                    style:GoogleFonts.jost(
                      textStyle:  TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 20,
                      ),
                    )

                ),
              ),
            )

            :

            FittedBox(
              fit: BoxFit.contain,
              child: Text(
                label,
                style:GoogleFonts.jost(
                 textStyle:  TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 22,
                  ),
                )

              ),
            ),
          ),
        ),
      ),
    );
  }
}
