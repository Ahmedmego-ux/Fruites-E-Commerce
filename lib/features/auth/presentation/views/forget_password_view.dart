import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_button.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custom_text_form_field.dart';
import 'package:fruit_ecommerce_app/core/helper_function/custome_appbar.dart';
import 'package:fruit_ecommerce_app/core/helper_function/show_snack_bar.dart';
import 'package:fruit_ecommerce_app/core/routes/routes.dart';
import 'package:fruit_ecommerce_app/features/auth/presentation/manger/forget_password/forget_password_cubit.dart';

class ForgetPasswordView extends StatefulWidget {
  ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final TextEditingController emailController = TextEditingController();

  final _formkey3 = GlobalKey<FormState>();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppBar(screenName: 'نسيان كلمة المرور'),
        backgroundColor: Color(0xffFFFFFF),
        body: Padding(
          padding: EdgeInsets.all(16.r),
          child: Form(
            key: _formkey3,
            child: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
              listener: (context, state) {
                if(state is ForgetPasswordSucccess){
                  showSnackBar(context, message: "Password reset email sent successfully");
                  Navigator.pushNamed(context, AppRoutes.loginView);
                }
                if(state is ForgetPasswordFaliure){
                  showSnackBar(context, message: state.errMessage,isSuccess: false);
                  
                }
              },
              builder: (context, state) {
                return Column(
                  children: [
                    Text(
                      'لا تقلق ، ما عليك سوى كتابة ايميلك وسنرسل رمز التحقق.',
                      style: TextStyle(
                        fontSize: 16.r,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff616A6B),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    CustomFormTextFormFeild(
                      controller: emailController,
                      hintText: "ايميلك",
                      sufixIcon: Icons.email,

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Email is required";
                        }

                        final email = value.trim();

                        final emailRegex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );

                        if (!emailRegex.hasMatch(email)) {
                          return "Enter a valid email";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 30.h),
                    if(state is ForgetPasswordLoading)
                    Center(child: CircularProgressIndicator())
                     else  CustomButton(
                      text: 'ارسال الكود ',
                      onTap: () {
                        if (_formkey3.currentState!.validate()) {
                          context.read<ForgetPasswordCubit>().forgetpassword(email: emailController.text.trim());
                        }
                      },
                    )
                   

                    
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
