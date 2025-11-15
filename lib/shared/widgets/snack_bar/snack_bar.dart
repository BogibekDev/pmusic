import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/core/extensions/theme_extension.dart';

void showInfoSnackBar(BuildContext context, String message) {
  final snackBar = SnackBar(
    backgroundColor: Colors.transparent,
    dismissDirection: DismissDirection.horizontal,
    elevation: 0,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.only(bottom: 74),
    content: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.blue50.withCustomOpacity(0.8),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              const Icon(Icons.info_outline_rounded),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  message,
                  style: context.styles.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
