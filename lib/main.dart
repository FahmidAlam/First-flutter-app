//import 'package:flutter/cupertino.dart';
//import 'package:supabase/supabase.dart';
import 'package:flutter/material.dart';
import 'package:section_g/Page/welcome_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
//stateless ,statefull
void main() async{
  await Supabase.initialize(
    url: "https://eurtzaffqqgmzdywdmcy.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV1cnR6YWZmcXFnbXpkeXdkbWN5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ1NzQ2MzgsImV4cCI6MjA4MDE1MDYzOH0.pmYFyM8aTp6iBaLu-yjkULZkCNMfgiCgbm6zlBizusc"
    );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WelcomePage(),
      //HomePage(),
    ); //home is the root pf the project
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Visca Barca",
          style: TextStyle(
            color: const Color.fromARGB(255, 243, 20, 4),
            fontWeight: FontWeight.bold,
            fontSize: 23,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.add_a_photo, color: const Color.fromARGB(255, 235, 30, 30)),
        ),
        backgroundColor: const Color.fromARGB(255, 16, 38, 134),

        // leading: Icon(Icons.accessibility_new,
        //   color: Colors.red,
        // ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(height: 200, width: 200, color: Colors.tealAccent),
            Text(
              "Stay Humble !!",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
              ),
            ),
            Image.asset(
              "pictures/bellingham_humbled.jpg",
              height: 200,
              width: 200,
            ),
            Image.asset("pictures/Visca_Barca.jpg", height: 200, width: 200),
            //Image.network("https://mcdn.wallpapersafari.com/medium/83/42/95YHZu.jpg",height: 200,width: 200,)
          ],
        ),
      ),
    );
  }
}


    // body:  Column(
    //     mainAxisAlignment :MainAxisAlignment.center,
    //     crossAxisAlignment: CrossAxisAlignment.end,
    //     children: [
    //     Text('flutter class',
    //     style: TextStyle(
    //       fontSize: 40,
    //       fontWeight: FontWeight.bold,
    //       color: Colors.black26
    //     )
    //     ),
    //     // SizedBox(
    //     //   height: 100,
    //     // ),
    //     Container(
    //         height: 200,
    //         width: 200,
    //         color: Colors.tealAccent ),
    //     // SizedBox(height: 100,),
    //     Container(
    //       height: 200,
    //       width: 100,
    //       color: Colors.indigo,
    //     )
    //   ],),
    //  via children we can take multiple widget, using rows and column
    // Center(child: Container(height: 100,width: 100,color: Colors.blue,)),
    //
    //   body:CircleAvatar(
    //       radius:200,
    //       //child: Image.asset("pictures/space.jpg")),
    //       backgroundImage: AssetImage("pictures/space.jpg"),
    //   )