import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LoginPage(),
    );
  }
} 


class LoginPage extends StatefulWidget {
  const LoginPage ({super.key});
//membuat state
  @override

  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> { 
  final _formKey = GlobalKey<FormState>();
  //membuat controler untuk form login
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void login() {
  if (_formKey.currentState!.validate()) {
    String username = _usernameController.text;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Login berhasil! Username: $username')),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomePage(username: username),
      ),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Login"),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Padding( 
        padding: EdgeInsets.all(16.0),
        child: Form( 
          key: _formKey,
          child: Column( 
            children: [ 
              TextFormField( 
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder()
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Username tidak boleh kosong';
                  }
                  if (value.length < 4) {
                    return 'Username minimal 4 huruf';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              TextFormField( 
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder()
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password tidak boleh kosong';
                  }
                  if (value.length < 4) {
                    return 'Password minimal 4 karakter';
                  }
                  return null;
                },
                obscureText: true,
              ),
              SizedBox(height: 16.0),
              ElevatedButton( 
                onPressed: login,
                child: const Text("Login"),
              )
            ],
          ),
        )
      ),
    );
  }
}