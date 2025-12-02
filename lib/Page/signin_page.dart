import 'package:flutter/material.dart';
import 'package:section_g/Page/signup_page.dart';
import 'package:section_g/authentication/auth_service.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final authService = AuthService ();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void signin() async{
    final email = _emailController.text;
    final password = _passwordController.text;

    try{
      await authService.signInWithEmailAndPassword(email,password);
    }
    catch(e){
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("error: $e")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("pictures/wallpaper.jpg", fit: BoxFit.fill),
          ),
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back, color: Colors.black),
            ),
          ),
          Column(
            //mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(flex: 1, child: SizedBox(height: 200)),
              Expanded(
                flex: 4,
                child: 
                Container(
                  padding: EdgeInsets.all(20),
                  height: 400,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight:Radius.circular(40) ),
                  ),
                  child:Center(
                    child: Column(    
                      children: [
                        SizedBox(height: 30,),
                        Text('welcome',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                        ),
                        SizedBox(height: 40,),
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                        SizedBox(height: 20,),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            border : OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30)
                            )
                          ),
                        ),
                        SizedBox(height: 30,),
                        ElevatedButton(onPressed:signin, 
                        child: Text("sign in")),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account ?"),
                            TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder:(context) =>SignupPage()));
                            }, child: Text('sign up')),
                          ],
                        ),
                      ],
                    ),
                    
                  ),
                ),
              ),
              
            ],
          ),
        ],
      ),
    );
  }
}


// Center(
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 30),
              //     padding: const EdgeInsets.all(25),
              //     decoration: BoxDecoration(
              //       color: const Color.fromARGB(255, 230, 235, 239),
              //       borderRadius: BorderRadius.circular(25),
              //       boxShadow: [
              //         BoxShadow(
              //           color: Colors.black26,
              //           blurRadius: 10,
              //           offset: const Offset(0, 5),
              //         ),
              //       ],
              //     ),
              // const Text(
              //   "Sign in",
              //   style: TextStyle(
              //     fontSize: 28,
              //     fontWeight: FontWeight.bold,
              //     color: Colors.black,
              //   ),
              // ),
              // const SizedBox(height: 20),
              // TextField(
              //   decoration: InputDecoration(
              //     hintText: 'Enter email',
              //     prefixIcon: const Icon(Icons.email_outlined),
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(15),
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 15),
              // TextField(
              //   obscureText: true,
              //   decoration: InputDecoration(
              //     hintText: 'Enter password',
              //     prefixIcon: const Icon(Icons.password),
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(15),
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 25),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceAround,
              //   children: [
              //     Text(
              //       "Don't have an account ?",
              //       style: TextStyle(fontSize: 15, color: Colors.black87),
              //     ),
              //     TextButton(
              //       onPressed: () {},
              //       child: Text('sign up', style: TextStyle(fontSize: 15)),
              //     ),
              //   ],
              // ),