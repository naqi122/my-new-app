import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_new_app/login.dart';
import 'package:my_new_app/main.dart';

class Signup extends StatefulWidget {
  @override
  State<Signup> createState() => _signup();
}

class _signup extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  bool isHidden = true;
  bool isHiddenConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300, 
        body:  SingleChildScrollView(
      padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Text(
            'Welcome to Signup',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade400),
          ),
          SizedBox(height: 30),
          Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                        .hasMatch(value)) {
                      return 'Enter valid Email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: passwordController,
                  obscureText: isHidden,
                  decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isHidden = !isHidden;
                          });
                        },
                        icon:
                            Icon(isHidden ? Icons.lock : Icons.lock_open),
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: isHiddenConfirm,
                  decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isHiddenConfirm = !isHiddenConfirm;
                          });
                        },
                        icon: Icon(isHiddenConfirm
                            ? Icons.lock
                            : Icons.lock_open),
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  validator: (value) {
                    if (confirmPasswordController.text !=
                        passwordController.text) {
                      return 'Passwords do not match';
                    }else if( value == null || value.length < 6 ){
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: phoneController,
                  decoration: InputDecoration(
                      labelText: 'Phone Number',
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15))),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Enter valid phone number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    
                    if (_formKey.currentState!.validate()) {
                      try {
                        await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim());
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute( builder: (context) => Login()));
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Signup Failed: $e')),
                        );
                      }
                    }
                  },
                  
                  child: Text(
                    'Signup',
                    style: TextStyle(
                       fontSize: 20,
                       fontWeight: FontWeight.w300,
                       color: Colors.green.shade400,
                       
                     ),
                    ),
                ),
                
                SizedBox(height: 30),
                TextButton(
                   onPressed: (){
                     Navigator.pop(context);
                  },
                 child: Text(
                  'Login',
                   style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w100,
                    color: Colors.blue.shade400,
                   ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    )
    );
  }
}
