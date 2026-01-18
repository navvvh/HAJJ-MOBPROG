import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/constants.dart';
import '../widgets/custom_font.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_textformfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
                  hintText: 'Firstname',
                  controller: firstnameController,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Required field' : null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Lastname',
                  controller: lastnameController,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Required field' : null,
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
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Required field' : null,
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Password',
                  controller: passwordController,
                  isObscure: true,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required field';
                    }
                    if (value.length < 6) {
                      return 'Password too short';
                    }
                    return null;
                  },
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                CustomTextFormField(
                  hintText: 'Confirm Password',
                  controller: confirmpasswordController,
                  isObscure: true,
                  height: ScreenUtil().setHeight(10),
                  width: ScreenUtil().setWidth(10),
                  fontSize: ScreenUtil().setSp(15),
                  fontColor: Colors.black,
                  hintTextSize: ScreenUtil().setSp(15),
                  onSaved: (value) {},
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required field';
                    }
                    if (value != passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),

                SizedBox(height: ScreenUtil().setHeight(10)),

                Text(
                  'Password should contain uppercase, lowercase, numbers, and special characters.',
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
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // TODO: registration logic
    }
  }
}
