import 'package:flutter/material.dart';
import 'package:library_new_project/custumwidget/field_custum.dart';
import 'package:library_new_project/view/bottam_bar.dart';
import 'package:library_new_project/view/register_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
String? loginname;
String? loginpass;

class _LoginScreenState extends State<LoginScreen> {
  final _name=TextEditingController();
    final _pass=TextEditingController();


  Future<void>loginaco()async{
  final prefs= await SharedPreferences.getInstance();
  loginname=prefs.getString("Name");
    loginpass=prefs.getString("pass");
    prefs.setBool("login", true);

    if(loginname==_name.text && loginpass==_pass.text){
      // ignore: use_build_context_synchronously
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Bottambar()));
    }else{
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Type correct name and password")));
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
          image: DecorationImage(image: AssetImage("assets/b61bf45a882ed6d3786143e81dcf6fe4.jpg"),alignment: Alignment.topLeft,fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            SizedBox(height: 350,),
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

                    SizedBox(height: 4,),
                    Text("Login to your account",style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.orangeAccent,
                      fontStyle:FontStyle.italic
                    ),),
                    SizedBox(height: 20,),
                    FieldCustum(controller: _name, hint: "", label: "Enter your full name"),
                      SizedBox(height: 10,),
                    FieldCustum(controller:_pass , hint: "", label: "password"),
                       SizedBox(height: 10,),
                   
                  Container(
                    width: 280 ,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(30)
                    ),
                    child: TextButton(                      
                      onPressed: (){
                        loginaco();
                      }, child: Center(child: Text("Login",style: TextStyle(color: Colors.yellow,fontSize: 25,fontWeight: FontWeight.bold),)))
                  ),
                  SizedBox(height: 20,),
                   Row(children: [SizedBox(width: 60,), Text("Don't have an account?",style: TextStyle(color: Colors.orangeAccent),),SizedBox(width: 3,), 
                    TextButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
                    }, child: Text("Register here"))],)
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