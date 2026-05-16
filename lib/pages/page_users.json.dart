import 'package:flutter/material.dart';
import 'package:tes/models/model_users.dart';
import 'package:tes/services/api_service.dart';
import 'package:tes/pages/page_user_detail.dart';

class PageUsersJson extends StatefulWidget {
  const PageUsersJson({super.key});

  @override
  State<PageUsersJson> createState() => _PageUsersJsonState();
}

class _PageUsersJsonState extends State<PageUsersJson> {
  late Future<List<ModelUsers>> futureUsers;
  List<ModelUsers> _users = [];
  List<ModelUsers> _filteredUsers = [];
  TextEditingController txtSearch = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureUsers = ApiService.fetchUsers();
    futureUsers.then((data) {
      setState(() {
        _users = data;
        _filteredUsers = data; // awal tampil semua
      });
    });
  }

  void _search(String query) {
    setState(() {
      _filteredUsers = _users.where((u) =>
      u.name.toLowerCase().contains(query.toLowerCase()) ||
          u.email.toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Users Json"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: txtSearch,
              onChanged: _search,
              decoration: const InputDecoration(
                labelText: "Search user",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          // ListView hasil filter
          Expanded(
            child: FutureBuilder<List<ModelUsers>>(
              future: futureUsers,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }


                if (_filteredUsers.isEmpty) {
                  return const Center(child: Text("Data tidak ditemukan"));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _filteredUsers.length,
                  itemBuilder: (context, index) {
                    final user = _filteredUsers[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            user.name[0].toUpperCase(), // huruf pertama nama
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        title: Text(user.name),
                        subtitle: Text("${user.email} • ${user.phone}"),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PageUserDetail(user: user),
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
