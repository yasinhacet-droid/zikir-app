import 'package:flutter/material.dart';

import '../models/dua.dart';
import '../theme/app_theme.dart';

/// Karte in der Übersicht für ein Gebet.
class DuaCard extends StatelessWidget {
  const DuaCard({
    super.key,
    required this.dua,
    required this.count,
    required this.onTap,
  });

  final Dua dua;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final complete = dua.hasCounter && count >= dua.target;
    final radius = BorderRadius.circular(20);

    return Material(
      color: AppColors.cardGreen,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        splashColor: AppColors.goldBorder,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: complete ? AppColors.gold : AppColors.goldBorder,
              width: complete ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.menu_book, color: AppColors.gold, size: 26),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dua.title,
                      style: const TextStyle(
                        color: AppColors.cream,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dua.arabic,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(
                        color: AppColors.lightGold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (dua.hasCounter)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (complete)
                          const Padding(
                            padding: EdgeInsets.only(right: 4),
                            child: Icon(
                              Icons.check_circle,
                              color: AppColors.gold,
                              size: 18,
                            ),
                          ),
                        Text(
                          '$count',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '/ ${dua.target}',
                      style:
                          const TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                  ],
                )
              else
                const Icon(Icons.chevron_right, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
