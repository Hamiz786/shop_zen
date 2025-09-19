import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shop_zen/Onboarding&Login/ShopZen_Login_Form.dart';

class signupbutton extends StatefulWidget {
  const signupbutton({super.key});

  @override
  State<signupbutton> createState() => _signupbuttonState();
}

class _signupbuttonState extends State<signupbutton> {
  @override
  bool _obscurePassword = true;
  final formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final FirebaseAuth Auth = FirebaseAuth.instance;

  void register() async {
    try {
      await Auth.createUserWithEmailAndPassword(
        email: emailController.text.toString().trim(),
        password: passwordController.text.toString(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registration Successful'),
          backgroundColor: Colors.green,
          showCloseIcon: true,
          duration: Duration(seconds: 3),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginForm()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registration Failed: ${e.toString()}'),
          backgroundColor: Colors.red,
          showCloseIcon: true,
          duration: Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool isChecked = false;
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Padding(

              padding: const EdgeInsets.only(top: 50, right: 150),
              child: Text(
                "SignUp with Email",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 50, right: 300),
              child: Text("Name"),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 10),
              child: TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Enter your Name",
                  hintStyle: TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.black, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.red, width: 1),
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(right: 270),
              child: Text("Email"),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 10),
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Enter Your Email",
                  hintStyle: TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.black, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.red, width: 1),
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(right: 215),
              child: Text("Password"),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 10),
              child: TextFormField(
                controller: passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  hintText: "Enter Your Password",
                  hintStyle: TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.black, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(7),
                    borderSide: BorderSide(color: Colors.red, width: 1),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator:(value) {
                  if(value == null || value.isEmpty){
                    return "Password Required";
                  }else if(value.length<8){
                    return 'Password must be more than ';
                  }else if(!RegExp(r'[A-Z]').hasMatch(value)){
                    return 'Password have atleast 1 capital word';
                  }else if(!RegExp(r'[0-9]').hasMatch(value)){
                    return ' password have one number';
                  }
                  return null;

                },
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Expanded(
                    child: Checkbox(
                      value: isChecked,
                      onChanged: (value) {
                        setState(() {
                          isChecked = value!;
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      text: "Agree with",
                      style: TextStyle(color: Colors.grey.shade700),
                      children: [
                        TextSpan(
                          text: " Terms & Conditions",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if(formKey.currentState!.validate()){
                register();}
                // showModalBottomSheet(
                //   context: context,
                //   backgroundColor: Colors.white,
                //   builder: (context) {
                //     return DraggableScrollableSheet(
                //       initialChildSize: 0.5,
                //       maxChildSize: 0.5,
                //       minChildSize: 0.2,
                //       builder: (context, scrollController) {
                //         return Column(
                //           children: [
                //             Icon(
                //               Icons.done_outline,
                //               color: Colors.green,
                //               size: 45,
                //             ),
                //             SizedBox(height: 30),
                //             Text(
                //               "SignUp Successful!",
                //               style: TextStyle(
                //                 fontWeight: FontWeight.bold,
                //                 fontSize: 25,
                //               ),
                //             ),
                //             SizedBox(height: 50),
                //             ElevatedButton(
                //               onPressed: () {},
                //               style: ElevatedButton.styleFrom(
                //                 backgroundColor: Color(0xFF4C34E9),
                //                 shape: RoundedRectangleBorder(
                //                   borderRadius: BorderRadius.circular(10),
                //                 ),
                //                 padding: EdgeInsets.symmetric(
                //                   horizontal: 150,
                //                   vertical: 15,
                //                 ),
                //               ),
                //               child: Text(
                //                 "Done",
                //                 style: TextStyle(color: Colors.white),
                //               ),
                //             ),
                //           ],
                //         );
                //       },
                //     );
                //   },
                // );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4C34E9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(horizontal: 140, vertical: 15),
              ),
              child: Text("SignUp", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
