/*

AUTH GATE - this will continuously listen to auth stage changes.

------------------------------------------------------------------

unauthenticated -> Login page
authenticated -> Profile page 


*/ 

import 'package:flutter/material.dart';
import 'package:section_g/Page/signin_page.dart';
import 'package:section_g/Page/welcome_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
/* 
This widget listens to supabase's authentication state changes (login,logout,session refresh)
and shows diffrent screens based on that
*/
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context,snapshot){
        //loading...
        if(snapshot.connectionState== ConnectionState.waiting){
          return const Scaffold();
        }
        // check if there is a valid session currently
        final   session = snapshot.hasData ? snapshot.data!.session : null;
        if(session==null){
          return WelcomePage();
        }else{
          return SigninPage();
        }
      },
    );
  }
}