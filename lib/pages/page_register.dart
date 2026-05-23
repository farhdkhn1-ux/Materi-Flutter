import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:tes/pages/page_login.dart';
import 'package:tes/services/api_service.dart';
import 'package:http/http.dart' as http;

class PageRegister extends StatefulWidget {
  const PageRegister({super.key});

  @override
  State<PageRegister> createState() => _PageRegisterState();
}

class _PageRegisterState extends State<PageRegister> {

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  final _namaLengkapController = TextEditingController();

  void register() async {
    if (_usernameController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _namaLengkapController.text.isEmpty) {
      _showSnackBar("Semua field harus diisi");
      return;
    }

    try {
      // final response = await http.post(
      //   Uri.parse(ApiService.urlRegister),
      //   headers:("Content-Type":"application/json") ,
      //   body: jsonEncode(response.body){
      //     "username": _usernameController.text,
      //     "password": _passwordController.text,
      //     "email": _emailController.text,
      //     "fullname": _namaLengkapController.text,
      //   },
      // );
      final response = await http.post(
        Uri.parse(ApiService.urlRegister),

        body: {
          'username': _usernameController.text,
          'password': _passwordController.text,
          'email': _emailController.text,
          'fullname': _namaLengkapController.text,
        },
      );

      final data = jsonDecode(response.body);
      print("STATUS: ${response.statusCode}"); // ← tambah ini
      print("BODY: ${response.body}");

      if (data["is_success"] == true) {
        _showSnackBar("Berhasil register");
        // kita arahkan ke halaman login
        Navigator.push(
            context, MaterialPageRoute(builder:  ( context)=> PageLogin()));
      } else {
        _showSnackBar("Gagal register ");
      }

    } catch (e) {
      _showSnackBar('Terjadi kesalahan saat melakukan registrasi ${e}');
    }

  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: _namaLengkapController,
                decoration: const InputDecoration(
                  labelText: "Nama Lengkap",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsGeometry.all(8.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor:Colors.deepOrange ),
                onPressed: register,
                child: const Text("Register"),
                ),
            ),



        ]
        ),
      ),
    );
  }
}