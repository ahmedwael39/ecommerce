import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/font_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/resources/values_manager.dart';
import 'package:ecommerce/core/utils/validator.dart';
import 'package:ecommerce/core/widgets/custom_text_field.dart';
import 'package:ecommerce/features/profile/domain/entities/profile.dart';
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart';
import 'package:ecommerce/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:ecommerce/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab();
  @override
  ProfileTabState createState() => ProfileTabState();
}

class ProfileTabState extends State<ProfileTab> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isNameReadOnly = true;
  bool _isEmailReadOnly = true;
  bool _isPhoneReadOnly = true;
  bool _isPasswordReadOnly = true;

  Profile? _cachedProfile;

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().getProfile();
  }

  void _fillControllers(Profile profile) {
    _cachedProfile = profile;
    _nameController.text = profile.name;
    _emailController.text = profile.email;
    _phoneController.text = profile.phone;
  }

  void _saveChanges() {
    context.read<ProfileCubit>().updateProfile(
          UpdateProfileParams(
            name: _nameController.text.isEmpty ? null : _nameController.text,
            // ✅ بعت الـ email بس لو اتغير عن الأصلي
            email: _emailController.text == _cachedProfile?.email
                ? null
                : _emailController.text.isEmpty
                    ? null
                    : _emailController.text,
            phone: _phoneController.text.isEmpty ? null : _phoneController.text,
            password: _passwordController.text.isEmpty
                ? null
                : _passwordController.text,
          ),
        );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSuccess) _fillControllers(state.profile);
        if (state is ProfileUpdateSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile updated successfully')),
          );
          setState(() {
            _isNameReadOnly = true;
            _isEmailReadOnly = true;
            _isPhoneReadOnly = true;
            _isPasswordReadOnly = true;
          });
          context.read<ProfileCubit>().getProfile();
        }
        if (state is ProfileUpdateError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: EdgeInsets.all(Insets.s20.sp),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(
                    SvgAssets.route,
                    height: Sizes.s40.h,
                    colorFilter: const ColorFilter.mode(
                      ColorManager.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(height: Sizes.s20.h),
                  if (_cachedProfile != null) ...[
                    Text(
                      'Welcome, ${_cachedProfile!.name}',
                      style: getSemiBoldStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s18,
                      ),
                    ),
                    Text(
                      _cachedProfile!.email,
                      style: getRegularStyle(
                        // ignore: deprecated_member_use
                        color: ColorManager.primary.withOpacity(.5),
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ],
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    // ignore: deprecated_member_use
                    borderBackgroundColor: ColorManager.primary.withOpacity(.5),
                    readOnly: _isNameReadOnly,
                    backgroundColor: ColorManager.white,
                    hint: 'Enter your full name',
                    label: 'Full Name',
                    controller: _nameController,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s18,
                    ),
                    suffixIcon: IconButton(
                      icon: SvgPicture.asset(SvgAssets.edit),
                      onPressed: () => setState(() => _isNameReadOnly = false),
                    ),
                    textInputType: TextInputType.text,
                    validation: Validator.validateFullName,
                    hintTextStyle: getRegularStyle(color: ColorManager.primary)
                        .copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    // ignore: deprecated_member_use
                    borderBackgroundColor: ColorManager.primary.withOpacity(.5),
                    readOnly: _isEmailReadOnly,
                    backgroundColor: ColorManager.white,
                    hint: 'Enter your email address',
                    label: 'E-mail address',
                    controller: _emailController,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s18,
                    ),
                    suffixIcon: IconButton(
                      icon: SvgPicture.asset(SvgAssets.edit),
                      onPressed: () => setState(() => _isEmailReadOnly = false),
                    ),
                    textInputType: TextInputType.emailAddress,
                    validation: Validator.validateEmail,
                    hintTextStyle: getRegularStyle(color: ColorManager.primary)
                        .copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    // ignore: deprecated_member_use
                    borderBackgroundColor: ColorManager.primary.withOpacity(.5),
                    readOnly: _isPhoneReadOnly,
                    backgroundColor: ColorManager.white,
                    hint: 'Enter your mobile no.',
                    label: 'Your mobile number',
                    controller: _phoneController,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s18,
                    ),
                    suffixIcon: IconButton(
                      icon: SvgPicture.asset(SvgAssets.edit),
                      onPressed: () => setState(() => _isPhoneReadOnly = false),
                    ),
                    textInputType: TextInputType.phone,
                    validation: Validator.validatePhoneNumber,
                    hintTextStyle: getRegularStyle(color: ColorManager.primary)
                        .copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    // ignore: deprecated_member_use
                    borderBackgroundColor: ColorManager.primary.withOpacity(.5),
                    readOnly: _isPasswordReadOnly,
                    backgroundColor: ColorManager.white,
                    hint: 'Enter your password',
                    label: 'Password',
                    controller: _passwordController,
                    isObscured: true,
                    labelTextStyle: getMediumStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s18,
                    ),
                    suffixIcon: IconButton(
                      icon: SvgPicture.asset(SvgAssets.edit),
                      onPressed: () =>
                          setState(() => _isPasswordReadOnly = false),
                    ),
                    textInputType: TextInputType.text,
                    validation: Validator.validatePassword,
                    hintTextStyle: getRegularStyle(color: ColorManager.primary)
                        .copyWith(fontSize: 18.sp),
                  ),
                  SizedBox(height: Sizes.s20.h),
                  if (state is ProfileUpdateLoading)
                    const Center(child: CircularProgressIndicator())
                  else
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveChanges,
                        child: const Text('Save Changes'),
                      ),
                    ),
                  SizedBox(height: Sizes.s50.h),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}