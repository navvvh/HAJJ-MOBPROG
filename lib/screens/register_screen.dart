import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../user_data.dart'; 
import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_textformfield.dart';
import '../widgets/custom_dialog.dart'; 

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController(); 
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _isPasswordObscure = true;
  bool _isConfirmPasswordObscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: ScreenUtil().screenWidth,
          padding: EdgeInsets.fromLTRB(
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(40),
            ScreenUtil().setWidth(25),
            ScreenUtil().setHeight(25),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: ScreenUtil().setHeight(25)),

                CustomFont(
                  text: 'Register Here',
                  fontSize: ScreenUtil().setSp(50),
                  fontFamily: 'Klavika',
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),

                SizedBox(height: ScreenUtil().setHeight(20)),

                CustomTextFormField(
                  hintText: 'First name',
                  controller: firstnameController,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null, 
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Last name',
                  controller: lastnameController,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Mobile Num',
                  controller: mobileController,
                  keyboardType: TextInputType.number, 
                  maxLength: 11,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Username',
                  controller: usernameController,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Password',
                  controller: passwordController,
                  isObscure: _isPasswordObscure,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordObscure ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordObscure = !_isPasswordObscure;
                      });
                    },
                  ),
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Confirm Password',
                  controller: confirmPasswordController,
                  isObscure: _isConfirmPasswordObscure,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isConfirmPasswordObscure ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _isConfirmPasswordObscure = !_isConfirmPasswordObscure;
                      });
                    },
                  ),
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) => null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                Text(
                  'Password should be 8 characters, a mixture of letter and numbers consisting of at least one special character with Uppercase and Lowercase letters.',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: ScreenUtil().setSp(12),
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: ScreenUtil().setHeight(25)),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'You have an account? ',
                      style: TextStyle(
                        color: Colors.black45,
                        fontSize: ScreenUtil().setSp(15),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.popAndPushNamed(context, '/login'),
                      child: Text(
                        'Login here',
                        style: TextStyle(
                          color: FB_DARK_PRIMARY,
                          fontSize: ScreenUtil().setSp(15),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: ScreenUtil().setHeight(20)),

                CustomInkwellButton(
                  onTap: register, 
                  height: ScreenUtil().setHeight(45),
                  width: ScreenUtil().screenWidth,
                  fontSize: ScreenUtil().setSp(15),
                  fontWeight: FontWeight.bold,
                  buttonName: 'Submit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void register() {
    if (firstnameController.text.isEmpty ||
        lastnameController.text.isEmpty ||
        mobileController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      
      customDialog(
        context,
        title: "Error",
        content: "All fields are required to continue.",
      );
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      customDialog(
        context,
        title: "Error",
        content: "Passwords do not match.",
      );
      return;
    }

    if (mobileController.text.length != 11) {
      customDialog(
        context,
        title: "Error",
        content: "The mobile number must be 11 digits.",
      );
      return;
    }

    String pattern = r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';
    RegExp regex = RegExp(pattern);

    if (!regex.hasMatch(passwordController.text)) {
      customDialog(
        context,
        title: "Error",
        content: "Password should be 8 characters, a mixture of letter and numbers consisting of at least one special character with Uppercase and Lowercase letters.",
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      UserData.users.add({
        'username': usernameController.text,
        'password': passwordController.text,
      });

      customDialog(
        context, 
        title: "Success", 
        content: "Registration Successful! Please login."
      );

      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.pop(context);
          Navigator.popAndPushNamed(context, '/login');
        }
      });
    }
  }
}