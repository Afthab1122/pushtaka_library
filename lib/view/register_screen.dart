import 'package:flutter/material.dart';
import 'package:library_new_project/custumwidget/field_custum.dart';
import 'package:library_new_project/view/bottam_bar.dart' show Bottambar;
import 'package:library_new_project/view/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _pass = TextEditingController();
  final _comformpass = TextEditingController();
  final _email = TextEditingController();
  final _dateofbirth = TextEditingController();

  Future<void> adduser() async {
    final prefs = await SharedPreferences.getInstance();

    if (_pass.text.trim() == _comformpass.text.trim()) {
      prefs.setString("Name", _name.text.trim());
      prefs.setString("email", _email.text.trim());
      prefs.setString("pass", _pass.text.trim());
      prefs.setString("comformpass", _comformpass.text.trim());
      prefs.setString("dateof", _dateofbirth.text.trim());
      prefs.setBool("login", true);
  await    Navigator.pushReplacement(
        //ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => Bottambar()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFF1E2A38),
          image: DecorationImage(
            image: AssetImage("assets/ASDFGHJ.png"),
            alignment: Alignment.topCenter,
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 250),
            Expanded(
              child: Container(
                padding: EdgeInsets.all(30),
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.40),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  children: [
                   
                    Text(
                      "Create a new account",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                        color: Colors.orangeAccent,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    SizedBox(height: 20),
                    FieldCustum(
                      controller: _name,
                      hint: "Full Name",
                      label: "Enter your full name",
                    ),

                    SizedBox(height: 20),
                    FieldCustum(
                      controller: _email,
                      hint: "Enter your email",
                      label: "Enter your email",
                    ),
                    SizedBox(height: 5),
                    FieldCustum(
                      controller: _dateofbirth,
                      hint: "",
                      label: "Date of birth",
                    ),
                    SizedBox(height: 5),
                    FieldCustum(controller: _pass, hint: "", label: "password"),
                    SizedBox(height: 5),
                    FieldCustum(
                      controller: _comformpass,
                      hint: "",
                      label: "Comform password",
                    ),
                    SizedBox(height: 5),
                    Container(
                      width: 280,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.pink,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextButton(
                        onPressed: () {
                          adduser();
                        },
                        child: Center(
                          child: Text(
                            "Register",
                            style: TextStyle(
                              color: Colors.yellow,
                              fontSize: 25,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(width: 60),
                        Text(
                          "Alredy have an account?",
                          style: TextStyle(color: Colors.orangeAccent),
                        ),
                        SizedBox(width: 3),
                        TextButton(onPressed: () {
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                        }, child: Text("Login here")),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
