import 'package:flutter/material.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
// ignore: unused_import
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/feature/gamesection/domain/entity/game_section_entity.dart';

class GroupSectionCard extends StatelessWidget {
  final GameSectionEntity game;

  const GroupSectionCard({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radius20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radius20),
        child: Stack(
          children: [
            // صورة الخلفية
            Positioned.fill(
              child: Image.network(game.imageUrl, fit: BoxFit.cover),
            ),
            // تدرج لوني داكن لقراءة النصوص
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.4),
                      Colors.black.withValues(alpha: 0.95),
                    ],
                  ),
                ),
              ),
            ),
            //  عدد اللاعبين بالأعلى
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      game.playersCount,
                      style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.people_outline,
                      color: Colors.white,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
            // تفاصيل اللعبة وزر اللعب بالأسفل
            Positioned(
              bottom: 14,
              left: 14,
              right: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    game.title,
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: Color(0xFFDFBA88),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        game.difficulty,
                        style: Theme.of(context).textTheme.displaySmall!
                            .copyWith(
                              fontSize: 12,
                              color: Colors.grey.shade400,
                            ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        game.duration,
                        style: Theme.of(context).textTheme.displaySmall!
                            .copyWith(
                              fontSize: 12,
                              color: Colors.grey.shade400,
                            ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.access_time,
                        size: 12,
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      AppStrings.groubCardButtonTitle,
                      style: Theme.of(
                        context,
                      ).textTheme.displayMedium!.copyWith(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
