import 'package:ecomerce_app/screens/auth/signup_screen.dart';
import 'package:ecomerce_app/screens/bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}
void signup(BuildContext context){
  // Navigate to sign-up screen
  Navigator.push(context, MaterialPageRoute(builder: (_) => signupPage()));
}


class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String username = "admin";
  String password = "admin123";
  void signin() {
    // Handle sign-in logic.
    if (_usernameController.text == username && _passwordController.text == password){
        //redirect to home screen
        Navigator.push(context, MaterialPageRoute(builder: (_) => bottomNavigation()));
        
        const snackBar = SnackBar(
                  /// need to set following properties for best effect of awesome_snackbar_content
                  elevation: 0,
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.transparent,
                  content: AwesomeSnackbarContent(
                    title: 'Login Success!',
                    message:
                        'You have successfully logged in!',

                    /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
                    contentType: ContentType.success,
                  ),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(snackBar);
                  
    }
    else if(_usernameController.text.isEmpty || _passwordController.text.isEmpty){
        const snackBar = SnackBar(
                  /// need to set following properties for best effect of awesome_snackbar_content
                  elevation: 0,
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.transparent,
                  content: AwesomeSnackbarContent(
                    title: 'Login failed!',
                    message:
                        'Please enter username and password!',

                    /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
                    contentType: ContentType.failure,
                  ),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(snackBar);
    }
    else{
      const snackBar = SnackBar(
                  /// need to set following properties for best effect of awesome_snackbar_content
                  elevation: 0,
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.transparent,
                  content: AwesomeSnackbarContent(
                    title: 'Login failed!',
                    message:
                        'username or password is incorrect!',

                    /// change contentType to ContentType.success, ContentType.warning or ContentType.help for variants
                    contentType: ContentType.failure,
                  ),
                );

                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(snackBar);    
    }
  }

  @override
  Widget build(BuildContext context) {
    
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
                  "https://static.vecteezy.com/system/resources/previews/015/584/182/original/online-shop-logo-design-free-vector.jpg",width: 150,height: 150,
                ),
              ),
              //welcome  message
              SizedBox(height: 20),
              Text("Welcome to ShoppeeFy",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 201, 74, 148))),
              //username textfield
              SizedBox(height: 20),
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  prefixIcon: Icon( Icons.person, color: const Color.fromARGB(255, 201, 74, 148),),
                  labelText: "Username",
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color.fromARGB(255, 201, 74, 148)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color.fromARGB(255, 201, 74, 148), width: 2),
                  ),
                ),
              ),
              //password textfield
              SizedBox(height: 15),
              TextField(
                controller: _passwordController,
                 obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: Icon( Icons.lock, color: const Color.fromARGB(255, 201, 74, 148),),
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color.fromARGB(255, 201, 74, 148)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: const Color.fromARGB(255, 201, 74, 148), width: 2),
                  ),
                ),
              ),
              //signin button
              SizedBox(height: 15),
              SizedBox( width: double.infinity,height: 40,
                child: ElevatedButton(
                  onPressed: signin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 201, 74, 148),
                    foregroundColor: Colors.white
                  ),
                  child: Text("Sign In"),
                ),
              ),
              //signup link
              SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  signup(context);
                },
                child: Text("Don't have an account? Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}