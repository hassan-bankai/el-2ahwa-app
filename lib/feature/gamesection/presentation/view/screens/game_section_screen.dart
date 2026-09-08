import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qahwa/core/constant/app_assets.dart';
// ignore: library_prefixes
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/feature/gamesection/presentation/view/widgets/group_section_card.dart';
// import 'package:qahwa/feature/gamesection/presentation/view/widgets/party_section_card.dart';
import 'package:qahwa/feature/gamesection/presentation/view_model/cubit/game_section_cubit.dart';

class GameSectionScreen extends StatelessWidget {
  const GameSectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset(AppAssets.notificationIcon, width: 24, height: 24),
            Spacer(),
            Text(AppStrings.appBarGameSectionTitle),
            SizedBox(width: 16),
            SizedBox(
              width: 36,
              height: 36,
              child: CircleAvatar(
                radius: AppSpacing.radius20,
                backgroundColor: AppColor.primaryTextColor,
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<GameSectionCubit, GameSectionState>(
        builder: (context, state) {
          if (state is GameSectionLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is GameSectionFailure) {
            return Center(child: Text(state.message));
          }

          if (state is GameSectionSuccess) {
            if (state.groupSections.isEmpty && state.partySections.isEmpty) {
              return Center(
                child: Text(
                  'تعذر تحميل الألعاب',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              );
            }
            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: AppSpacing.allX1,
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      if (state.groupSections.isNotEmpty) ...[
                        Text(
                          AppStrings.groupSectionTitle,
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.end,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ]),
                  ),
                ),
                if (state.groupSections.isNotEmpty)
                  SliverPadding(
                    padding: AppSpacing.horizontalX2,
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return GroupSectionCard(
                          game: state.groupSections[index],
                        );
                      }, childCount: state.groupSections.length),
                    ),
                  ),
                // SliverPadding(
                //   padding: const EdgeInsets.all(8.0),
                //   sliver: SliverList(
                //     delegate: SliverChildListDelegate([
                //       if (state.partySections.isNotEmpty) ...[
                //         const SizedBox(height: 12),
                //         Text(
                //           'ألعاب الحفلات',
                //           style: Theme.of(context).textTheme.titleLarge
                //               ?.copyWith(
                //                 color: Color(0xFFF1DFD3),
                //                 fontWeight: FontWeight.bold,
                //               ),
                //           textAlign: TextAlign.end,
                //         ),
                //         const SizedBox(height: 12),
                //       ],
                //     ]),
                //   ),
                // ),
                // if (state.partySections.isNotEmpty)
                //   SliverPadding(
                //     padding: const EdgeInsets.only(
                //       left: 16.0,
                //       right: 16.0,
                //       bottom: 24.0,
                //     ),
                //     sliver: SliverList(
                //       delegate: SliverChildBuilderDelegate((context, index) {
                //         return PartySectionCard(
                //           game: state.partySections[index],
                //         );
                //       }, childCount: state.partySections.length),
                //     ),
                //   ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
