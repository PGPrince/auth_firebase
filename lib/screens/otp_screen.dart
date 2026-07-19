import 'package:auth_firebase/posts/posts_screen.dart';
import 'package:auth_firebase/screens/home_screen.dart';
import 'package:auth_firebase/utils/utils.dart';
import 'package:auth_firebase/widgets/round_button_widget.dart';
import 'package:auth_firebase/widgets/text_form_field_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OtpScreen extends StatefulWidget {
  final String verificatiionId;
  const OtpScreen({super.key, required this.verificatiionId});

  @override
  State<OtpScreen> createState() => OtpScreenState();
}

class OtpScreenState extends State<OtpScreen> {
  bool loading = false;
  final otpController = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Verification'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Column(
            children: [
              TextFormFieldWidget(
                controller: otpController,
                hintText: 'Enter 6 digit codes',
              ),
              SizedBox(height: 30),

              RoundButtonWidget(
                loading: loading,
                onTap: () async {
                  setState(() {
                    loading = true;
                  });
                  final credential = PhoneAuthProvider.credential(
                    verificationId: widget.verificatiionId,
                    smsCode: otpController.text.toString(),
                  );

                  try {
                    setState(() {
                      loading = true;
                    });

                    await auth.signInWithCredential(credential);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PostsScreen()),
                    );
                  } catch (e) {
                    setState(() {
                      loading = true;
                    });
                    Utils().toastMessage(e.toString());
                  }
                },
                text: 'Verify',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
