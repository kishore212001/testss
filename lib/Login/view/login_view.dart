import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../GlobalComponents/Global_Flag.dart';
import '../../GlobalComponents/Global_Widgets/Textform_field.dart';
import '../../HomePage/view/homePage_view.dart';
import '../widgets/custom_orange_painter.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController emailController;
  late TextEditingController passwordController;

@override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController =
        TextEditingController(text: "admin@test.com"?? "");
    passwordController =
        TextEditingController(text: "12345678" ?? "");
}
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
      return Sizer(builder: (context, orientation, deviceType) {
      return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              // Orange curved left-side design
              // =====================================
              // ORANGE LEFT 20-25% CURVED DESIGN
              // =====================================
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: CustomPaint(
                    painter: OrangeCurvePainter(),
                  ),
                ),
              ),
              // ORANGE RIGHT CURVED DESIGN
              // =====================================
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 420,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                           Text(
                           GlobalFlag.login,
                             style: GoogleFonts.poppins(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                           SizedBox(height: 10.h),

                          // Email
                          GlobalTextFormField(
                            controller: emailController,
                            labelText: GlobalFlag.email,
                            required: true,
                            prefixIcon: Icons.email_outlined,
                            textInputType: TextInputType.emailAddress,
                          ),

                          SizedBox(height: 3.h),

                          // Password
                          GlobalTextFormField(
                            controller: passwordController,
                            labelText: GlobalFlag.password,
                            required: true,
                            prefixIcon: Icons.lock_outline,
                            textInputType: TextInputType.visiblePassword,
                          ),

                          const SizedBox(height: 30),

                          SizedBox(
                            width: double.infinity,
                            height: 7.5.h,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Login successful"),
                                    ),
                                  );
                                  Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const HomepageView()));
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child:  Text(
                                GlobalFlag.login,
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),);
    });
  }
}


