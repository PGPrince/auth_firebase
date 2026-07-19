import 'package:auth_firebase/screens/home_screen.dart';
import 'package:auth_firebase/widgets/round_button_widget.dart';
import 'package:auth_firebase/widgets/text_form_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class ResetScreen extends StatefulWidget {
  const ResetScreen({super.key});

  @override
  State<ResetScreen> createState() => ResetScreenState();
}

class ResetScreenState extends State<ResetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, title: Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Column(
            children: [
              TextFormFieldWidget(hintText: 'Enter you email'),
              SizedBox(height: 10),
              TextFormFieldWidget(hintText: 'Enter your password'),
              SizedBox(height: 10),

              SizedBox(height: 10),

              RoundButtonWidget(onTap: () {}, text: 'Login'),
              SizedBox(height: 20),
              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1, color: Colors.black)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('OR'),
                  ),
                  Expanded(child: Divider(thickness: 1, color: Colors.black)),
                ],
              ),

              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account? "),
                  TextButton(
                    onPressed: () {},
                    child: Text('LogIn', style: TextStyle(color: Colors.blue)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
