import 'package:flutter/material.dart';
import 'package:tes/dasar/pageUtama.dart';

class PageSimpleFormDart extends StatefulWidget {
  const PageSimpleFormDart({super.key});

  @override
  State<PageSimpleFormDart> createState() => _PageSimpleFormState();
}

class _PageSimpleFormState extends State<PageSimpleFormDart> {

  TextEditingController txtUsername = TextEditingController();
  TextEditingController txtPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page Simple Form'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Column(
        children: [

          const SizedBox(height: 20),

          Card(
            margin: const EdgeInsets.all(10),
            child: Container(
              width: double.infinity,
              height: 80,
              padding: const EdgeInsets.all(15),
              color: Colors.lightBlue,
              alignment: Alignment.centerLeft,
              child: const Text(
                "Form Simple Login",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.all(10),
            child: TextFormField(
              controller: txtUsername,
              decoration: const InputDecoration(
                labelText: 'Username',
                labelStyle: TextStyle(color: Colors.lightBlue),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Container(
            margin: const EdgeInsets.all(10),
            child: TextFormField(
              controller: txtPassword,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                labelStyle: TextStyle(color: Colors.lightBlue),
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: 200,
            child: ElevatedButton(
              onPressed: () {

                String username = txtUsername.text;
                String password = txtPassword.text;

                print("Username : $username");
                print("Password : $password");

                if (username == "admin" && password == "admin") {

                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PageUtama()),
                  );
                } else {

                  print("Username atau Password salah");
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Login gagal: Username atau Password salah"),
                      
                    ),
                  );
                }




              },
              child: const Text("Login"),
            ),
          ),
        ],
      ),
    );
  }
}