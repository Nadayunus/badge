import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LOGIN'),centerTitle: true,backgroundColor: Colors.blue,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'email'),),
            SizedBox(height: 10,),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'pssword'),),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){}, child: Text('Login'))
          ],
        ),
      ),
    );
  }
}