// import 'package:flutter/material.dart';
// class WelcomePage extends StatelessWidget {
//   const WelcomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(child: Image.asset("pictures/wallpaper.jpg",fit: BoxFit.fill,)),
//
//           Column(
//             children:[
//               Text('welcome back'),
//               Text('enter your details')
//             ]
//           )
//
//           ],
//           ),
//       );
//
//   }
// }

//import "dart:ffi";

import "package:flutter/material.dart";
import "package:section_g/Page/signin_page.dart";

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
            children:[
              Positioned.fill (child: Image.asset("pictures/wallpaper.jpg",fit: BoxFit.fill,)),
              Center(
                child: Column(
                    children:[
                      SizedBox(height: 200,),
                      Text("Welcome",style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 50,
                      ),
                      ),
                      SizedBox(height:20),
                      Text("Enter Your Details:",style: TextStyle(
                          color:Colors.white,
                          fontSize: 20
                      ),
                      ),
                      SizedBox(height: 300,),
                      ElevatedButton(
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SigninPage()));
                          }, child:Text('Next'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            minimumSize: Size(150,50),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )
                          ),
                      ),
                    ]
                ),
              ),
            ]
        )
    );
  }
}

