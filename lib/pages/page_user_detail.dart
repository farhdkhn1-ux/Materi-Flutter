import 'package:flutter/material.dart';
import 'package:tes/models/model_users.dart';

class PageUserDetail extends StatelessWidget {
  final ModelUsers user;

  const PageUserDetail({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Center(
              child: CircleAvatar(
                radius: 50,
                child: Text(
                  user.name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text("ID: ${user.id}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text("Name: ${user.name}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text("Username: ${user.username}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text("Email: ${user.email}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text("Phone: ${user.phone}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text("Website: ${user.website}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Text("Address:", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("${user.address.street}, ${user.address.suite}"),
            Text("${user.address.city}, ${user.address.zipcode}"),
            Text("Geo: lat ${user.address.geo.lat}, lng ${user.address.geo.lng}"),
            const SizedBox(height: 20),
            Text("Company:", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Name: ${user.company.name}"),
            Text("Catch Phrase: ${user.company.catchPhrase}"),
            Text("BS: ${user.company.bs}"),
          ],
        ),
      ),
    );
  }
}
