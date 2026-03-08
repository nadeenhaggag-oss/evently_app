import 'package:evently_app/core/firebase_functions.dart';
import 'package:evently_app/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          InkWell(
            onTap: () {
              FirebaseFunctions.signOut();
              Navigator.pushNamed(context, LoginScreen.routeName);
            },
            child: Text("Sign Out"),
          ),
        ],
      ),
    );
  }
}
