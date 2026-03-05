

import 'package:ecomerce_app/screens/auth/signin_screen.dart';
import 'package:flutter/material.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
class signupPage extends StatelessWidget {
  const signupPage({super.key});


  @override
  Widget build(BuildContext context) {
    void loginPage(){
      Navigator.push(context, MaterialPageRoute(builder: (_) => SigninScreen()));
    }
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();
  String username = "admin";
  String password = "admin123";
  String confirmPassword = "admin123";

    void createAccount(){
      // Handle account creation logic here
      if (usernameController.text == username && passwordController.text == password && confirmPassword == password){
        //redirect to home screen
        Navigator.push(context, MaterialPageRoute(builder: (_) => SigninScreen()));
        
        const snackBar = SnackBar(
                  /// need to set following properties for best effect of awesome_snackbar_content
                  elevation: 0,
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.transparent,
                  content: AwesomeSnackbarContent(
                    title: 'Account Created!',
                    message:
                        'You have successfully created an account!',

                    /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
                    contentType: ContentType.success,
                  ),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(snackBar);
                  
    }

    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //logo
              Container(
                child: Image.network(
                  "https://img.freepik.com/premium-vector/checkout-vector-illustration_1186366-45241.jpg",width: 150,height: 150,
                ),
              ),
              SizedBox(height: 20),
              //welcome  message
              Text(
                  "Please sign up to continue",
                  style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 123, 40, 233),
                ),
              ),
              SizedBox(height: 20),
              //username textfield
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.person,
                    color: const Color.fromARGB(255, 123, 40, 233),
                  ),
                  labelText: "username",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 40, 233),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 40, 233),
                      width: 2,
                    ),
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              //password textfield
              SizedBox(height: 15),
              TextField(
                obscureText: true,
                controller: passwordController,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock,
                    color: const Color.fromARGB(255, 123, 40, 233),
                  ),
                  labelText: "password",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                     color: const Color.fromARGB(255, 123, 40, 233),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 40, 233),
                      width: 2,
                    ),
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              //confirm password textfield
              TextField(
                obscureText: true,
                controller: confirmpasswordController,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock,
                    color: const Color.fromARGB(255, 123, 40, 233),
                  ),
                  labelText: "confirm password",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 40, 233),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 123, 40, 233),
                      width: 2,
                    ),
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              //signup button
              SizedBox( width: double.infinity,height: 40,
                child: ElevatedButton(
                  onPressed: createAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 123, 40, 233),
                    foregroundColor: Colors.white
                  ),
                  child: Text("Sign Up"),
                ),
              ),
              //signin link
              SizedBox(height: 15),
              TextButton(
                onPressed: loginPage,
                style: TextButton.styleFrom(
                  foregroundColor: const Color.fromARGB(255, 123, 40, 233),
                ),
                child: Text("Do you already have an account?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
