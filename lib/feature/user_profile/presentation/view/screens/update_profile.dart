import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_app_bar.dart';
import 'package:qahwa/core/common/widgets/custom_btn_widget.dart';
import 'package:qahwa/core/common/widgets/custom_text_form_field.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/core/constant/app_strings.dart';
import 'package:qahwa/core/theme/app_color.dart';
import 'package:qahwa/core/theme/app_theme.dart';
import 'package:qahwa/core/utils/app_toastfication.dart';
import 'package:qahwa/core/utils/validator.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_cubit.dart';
import 'package:qahwa/feature/user_profile/presentation/view_model/cubit/profile_intent.dart';
import 'package:toastification/toastification.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final ImagePicker _imagePicker = ImagePicker();

  XFile? selectedImage;

  String? currentImageUrl;
  String currentEmail = '';

  @override
  void initState() {
    super.initState();

    context.read<ProfileCubit>().handleIntent(const GetUserDataIntent());
  }

  Future<void> pickImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    setState(() {
      selectedImage = image;
    });
  }

  void saveChanges() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    context.read<ProfileCubit>().handleIntent(
      EditProfileIntent(
        name: nameController.text.trim(),
        email: currentEmail,
        image: selectedImage,
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is GetUserDataSuccess) {
          nameController.text = state.userEntity.displayName;
          currentEmail = state.userEntity.email;
          currentImageUrl = state.userEntity.photoUrl;

          setState(() {});
        }

        if (state is EditProfileSuccess) {
          AppToast.showToast(
            context: context,
            title: AppStrings.updateProfileTitle,
            description: AppStrings.updateProfileSuccess,
            type: ToastificationType.success,
          );
          Navigator.pop(context);
        }

        if (state is EditProfileFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final isLoading = state is EditProfileLoading;
        final isGettingData = state is GetUserDataLoading;

        return Scaffold(
          body: Padding(
            padding: AppSpacing.allX2,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    customAppBar(
                      centerTitle: true,
                      title: Text(
                        AppStrings.editProfile,
                        style: appTheme.textTheme.labelMedium?.copyWith(
                          fontSize: 20,
                          fontWeight: .w600,
                        ),
                      ),
                      leading: IconButton(
                        onPressed: isLoading
                            ? null
                            : () => Navigator.pop(context),
                        icon: const Icon(
                          LucideIcons.arrowLeft,
                          color: AppColor.primaryTextColor,
                        ),
                      ),
                    ),

                    verticalSpace(32),

                    Container(
                      width: double.infinity,
                      padding: AppSpacing.allX3,
                      decoration: BoxDecoration(
                        color: AppColor.layoutContainer,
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
                                  offset: Offset(0, 0),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 50,
                                  backgroundColor: AppColor.primaryTextColor,
                                  backgroundImage: selectedImage != null
                                      ? FileImage(File(selectedImage!.path))
                                      : currentImageUrl != null &&
                                            currentImageUrl!.isNotEmpty
                                      ? NetworkImage(currentImageUrl!)
                                      : null,
                                  child:
                                      selectedImage == null &&
                                          (currentImageUrl == null ||
                                              currentImageUrl!.isEmpty)
                                      ? const Icon(LucideIcons.user, size: 50)
                                      : null,
                                ),

                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: InkWell(
                                    onTap: isLoading ? null : pickImage,
                                    borderRadius: BorderRadius.circular(50),
                                    child: const CircleAvatar(
                                      radius: 18,
                                      backgroundColor: AppColor.primaryColor,
                                      child: Icon(LucideIcons.pencil, size: 20),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          verticalSpace(24),

                          CustomTextFormField(
                            controller: nameController,
                            validator: Validator.validateName,
                            hintText: AppStrings.enterSignUpUserName,
                            keyboardType: TextInputType.name,
                            action: TextInputAction.done,
                            suffixWidget: const Icon(
                              LucideIcons.userRound,
                              color: AppColor.secondaryTextColor,
                              weight: 2,
                            ),
                          ),

                          verticalSpace(24),

                          CommonBtn(
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.white,
                                blurRadius: 6,
                                spreadRadius: .2,
                                offset: Offset(0, 0),
                              ),
                            ],
                            onTap: isLoading || isGettingData
                                ? null
                                : saveChanges,
                            child: isLoading
                                ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(),
                                  )
                                : Text(
                                    AppStrings.saveChanges,
                                    style: appTheme.textTheme.labelMedium
                                        ?.copyWith(
                                          color: AppColor.btnTextColor,
                                          fontWeight: .w700,
                                          fontSize: 20,
                                        ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
