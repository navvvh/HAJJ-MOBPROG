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

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  
  bool _isPasswordObscure = true;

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

                // FIRST NAME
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

                // LAST NAME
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

                // MOBILE NUMBER 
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

                // USERNAME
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

                // PASSWORD
                CustomTextFormField(
                  hintText: 'Password',
                  controller: passwordController,
                  isObscure: _isPasswordObscure,
                  // Eye Icon Logic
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
    // 1. CHECK EMPTY FIELDS
    if (firstnameController.text.isEmpty ||
        lastnameController.text.isEmpty ||
        mobileController.text.isEmpty ||
        usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      
      customDialog(
        context,
        title: "Error",
        content: "All fields are required to continue.",
      );
      return;
    }

    // 2. CHECK MOBILE NUMBER
    if (mobileController.text.length != 11) {
      customDialog(
        context,
        title: "Error",
        content: "The mobile number must be 11 digits.",
      );
      return;
    }

    // 3. CHECK PASSWORD COMPLEXITY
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

    // 4. SAVE TO DATABASE & NAVIGATE
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      // --- NEW LOGIC START ---
      // Save data to UserData
      UserData.users.add({
        'username': usernameController.text,
        'password': passwordController.text,
      });

      // Optional: Print to debug console
      print("User Saved: ${usernameController.text}");
      // --- NEW LOGIC END ---

      customDialog(
        context, 
        title: "Success", 
        content: "Registration Successful! Please login."
      );

      // Delay then navigate back to login
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pop(context); // Closes the dialog
        Navigator.popAndPushNamed(context, '/login'); // Goes to Login
      });
    }
  }
}