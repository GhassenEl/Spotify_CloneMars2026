import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:spotify_mars_2026/utils/constants/colors.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late GlobalKey<FormState> _formkey;
  bool _passwordInvisible = true;

  @override
  void initState() {
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _formkey = GlobalKey<FormState>();
    // implement initState
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    // implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: SvgPicture.asset(
              "assets/images/logo-spotify.svg",
              height: 30,
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset("assets/images/logo-spotify.svg"),
                  SizedBox(height: 10),
                  Text(
                    "Hello! Register to get started",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _nameController,
                    maxLines: 1,
                    decoration: InputDecoration(
                      labelText: "Enter your name",
                      prefixIcon: Icon(Icons.person),
                    ),
                    validator:
                        MultiValidator([
                          RequiredValidator(errorText: "* Required"),
                        ]).call,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _emailController,
                    maxLines: 1,
                    decoration: InputDecoration(
                      labelText: "Enter your email",
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    validator:
                        MultiValidator([
                          RequiredValidator(errorText: "* Required"),
                          EmailValidator(
                            errorText: "Please entre a valid email address",
                          ),
                        ]).call,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: _passwordController,
                    maxLines: 1,
                    obscureText: _passwordInvisible,
                    decoration: InputDecoration(
                      labelText: "Enter your password",
                      prefixIcon: Icon(Icons.lock),
                      suffix: IconButton(
                        onPressed: () {
                          setState(() {
                            _passwordInvisible = !_passwordInvisible;
                          });
                        },
                        icon: Icon(
                          _passwordInvisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    validator:
                        MultiValidator([
                          RequiredValidator(errorText: "* Required"),
                          MinLengthValidator(
                            6,
                            errorText:
                                "Password must be at least 6 characters.",
                          ),
                          MaxLengthValidator(
                            15,
                            errorText:
                                "Password must not exceed 15 characters.",
                          ),
                        ]).call,
                  ),

                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_formkey.currentState!.validate()) {
                        // Succès (placeholder).
                        debugPrint("success");
                      } else {
                        // Erreur (placeholder).
                        debugPrint("error");  
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text("Sign up"),
                  ),
                  SizedBox(height: 10),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignupPage()),
                        );
                      },
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: Theme.of(context).textTheme.bodyMedium,
                          children: [
                            TextSpan(text: "Already have an account? "),
                            TextSpan(
                              text: "Login! ",
                              style: TextStyle(color: TColors.primary),
                            ),
                          ],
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
    );
  }
}
