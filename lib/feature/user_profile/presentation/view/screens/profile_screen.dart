import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_app_bar.dart';
import 'package:qahwa/core/common/widgets/custom_btn_widget.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_cubit.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_intent.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is LogoutSuccess) {
            Navigator.pushReplacementNamed(context, AppRoutes.loginRoute);
          }
        },
        builder: (context, state) {
          return BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is GetUserDataLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetUserDataFailure) {
                return Center(
                  child: Text(
                    state.message,
                    style: appTheme.textTheme.bodyMedium,
                  ),
                );
              }
              if (state is LogoutLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is LogoutFailure) {
                return Center(
                  child: Text(
                    state.message,
                    style: appTheme.textTheme.bodyMedium,
                  ),
                );
              }
              if (state is GetUserDataSuccess) {
                final user = state.userEntity;

                return Padding(
                  padding: AppSpacing.allX2,
                  child: Column(
                    children: [
                      customAppBar(
                        centerTitle: true,
                        title: Text(
                          AppStrings.profile,
                          style: appTheme.textTheme.labelMedium?.copyWith(
                            fontSize: 20,
                            fontWeight: .w600,
                          ),
                        ),
                        toolbarHeight: 40,
                        actions: [
                          appBarIconButton(
                            icon: LucideIcons.settings,
                            onPressed: () {},
                          ),
                          appBarIconButton(
                            icon: LucideIcons.share2,
                            onPressed: () {},
                          ),
                        ],
                        leading: appBarIconButton(
                          icon: LucideIcons.arrowLeft,
                          onPressed: () {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.loginRoute,
                            );
                          },
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: AppSpacing.allX3,
                        decoration: BoxDecoration(
                          color: AppColor.secondaryLayoutContainerColor,
                          border: Border.all(
                            color: AppColor.shadowColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(AppSpacing.x3),
                        ),
                        child: Column(
                          children: [
                            Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xff9E7B59),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 50,
                                backgroundColor: AppColor.primaryTextColor,
                                backgroundImage: user.photoUrl.isNotEmpty
                                    ? NetworkImage(user.photoUrl)
                                    : null,
                                child: user.photoUrl.isEmpty
                                    ? const Icon(LucideIcons.user, size: 50)
                                    : null,
                              ),
                            ),

                            verticalSpace(8),

                            Text(
                              user.displayName,
                              style: appTheme.textTheme.labelLarge?.copyWith(
                                fontSize: 24,
                                color: AppColor.primaryTextColor,
                                fontWeight: .w700,
                              ),
                            ),

                            vSpace1,

                            CustomDetailsContainer(
                              boxDecoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColor.shadowColor,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: user.email,
                              textStyle: appTheme.textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColor.primaryTextColor,
                                    fontSize: 14,
                                    fontWeight: .w500,
                                  ),
                            ),

                            vSpace1,

                            Row(
                              children: [
                                Expanded(
                                  child: CustomDetailsContainer(
                                    boxDecoration: BoxDecoration(
                                      color: const Color(0xff3B2B1D),
                                      border: Border.all(
                                        color: AppColor.shadowColor,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: '${AppStrings.level} ${user.level}',
                                    textStyle: appTheme.textTheme.labelSmall
                                        ?.copyWith(
                                          color: const Color(0xffD1A378),
                                          fontSize: 16,
                                          fontWeight: .bold,
                                        ),
                                  ),
                                ),

                                horizontalSpace(16),

                                Expanded(
                                  child: CustomDetailsContainer(
                                    boxDecoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColor.shadowColor,
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    title: DateFormat(
                                      'dd/MM/yyyy',
                                    ).format(user.createdAt),
                                    textStyle: appTheme.textTheme.labelSmall
                                        ?.copyWith(
                                          color: AppColor.primaryTextColor,
                                          fontSize: 14,
                                          fontWeight: .w500,
                                        ),
                                  ),
                                ),
                              ],
                            ),

                            verticalSpace(10),
                            CommonBtn(
                              boxShadow: [
                                const BoxShadow(
                                  color: Colors.white,
                                  blurRadius: 6,
                                  spreadRadius: .2,
                                ),
                              ],
                              onTap: () async {
                                await Navigator.pushNamed(
                                  context,
                                  AppRoutes.updateProfileRoute,
                                );

                                if (!context.mounted) return;

                                context.read<ProfileCubit>().handleIntent(
                                  const GetUserDataIntent(),
                                );
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    AppStrings.editProfile,
                                    style: appTheme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: AppColor.btnTextColor,
                                          fontWeight: .w700,
                                          fontSize: 20,
                                        ),
                                  ),
                                  const Icon(LucideIcons.pencil),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      vSpace2,

                      Row(
                        children: [
                          Expanded(
                            child: CustomLayoutContainer(
                              color: const Color(0xff231A12),
                              child: Column(
                                mainAxisAlignment: .center,
                                children: [
                                  Text(
                                    '${user.gamesWon}',
                                    style: appTheme.textTheme.labelLarge
                                        ?.copyWith(
                                          color: const Color(0xffF2BE8C),
                                          fontSize: 24,
                                          fontWeight: .w700,
                                        ),
                                  ),
                                  Text(
                                    AppStrings.wins,
                                    style: appTheme.textTheme.labelLarge
                                        ?.copyWith(
                                          color: AppColor.primaryTextColor,
                                          fontSize: 20,
                                          fontWeight: .w400,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          horizontalSpace(10),

                          Expanded(
                            child: CustomLayoutContainer(
                              color: const Color(0xff231A12),
                              child: Column(
                                mainAxisAlignment: .center,
                                children: [
                                  Text(
                                    '${user.gamesPlayed}',
                                    style: appTheme.textTheme.labelLarge
                                        ?.copyWith(
                                          color: AppColor.primaryTextColor,
                                          fontSize: 24,
                                          fontWeight: .w700,
                                        ),
                                  ),
                                  Text(
                                    AppStrings.duels,
                                    style: appTheme.textTheme.labelLarge
                                        ?.copyWith(
                                          color: const Color(0xffA6D3A2),
                                          fontSize: 20,
                                          fontWeight: .w400,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      vSpace2,

                      CustomDetailsContainer(
                        boxDecoration: BoxDecoration(
                          border: Border.all(
                            color: AppColor.shadowColor,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: AppStrings.lastseen,
                        textStyle: appTheme.textTheme.labelSmall?.copyWith(
                          color: AppColor.primaryTextColor,
                          fontSize: 18,
                          fontWeight: .w500,
                        ),
                      ),

                      vSpace1,

                      Text(
                        DateFormat('dd/MM/yyyy').format(user.lastSeen),
                        style: appTheme.textTheme.labelSmall?.copyWith(
                          color: AppColor.primaryTextColor,
                          fontSize: 18,
                          fontWeight: .w500,
                        ),
                      ),

                      vSpace2,

                      CommonBtn(
                        boxShadow: [],
                        onTap: () {
                          context.read<ProfileCubit>().handleIntent(
                            const LogoutIntent(),
                          );
                        },
                        child: Text(
                          AppStrings.logout,
                          style: appTheme.textTheme.labelMedium?.copyWith(
                            color: AppColor.btnTextColor,
                            fontWeight: .w700,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox();
            },
          );
        },
      ),
    );
  }
}

class CustomDetailsContainer extends StatelessWidget {
  const CustomDetailsContainer({
    super.key,
    required this.title,
    required this.boxDecoration,

    required this.textStyle,
  });
  final String title;
  final BoxDecoration boxDecoration;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6),
      width: .infinity,
      alignment: .center,
      decoration: boxDecoration,
      child: Text(title, style: textStyle),
    );
  }
}

class CustomLayoutContainer extends StatelessWidget {
  const CustomLayoutContainer({super.key, this.color, this.child});
  final Color? color;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      padding: AppSpacing.allX2,
      decoration: BoxDecoration(
        color: AppColor.secondaryLayoutContainerColor,
        border: Border.all(color: AppColor.shadowColor, width: 2),
        borderRadius: BorderRadius.circular(AppSpacing.x3),
      ),
      child: child,
    );
  }
}
