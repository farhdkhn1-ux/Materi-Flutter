import 'package:flutter/material.dart';
import 'package:tes/models/model_photos.dart';
import 'package:tes/pages/page_photo_detail.dart';
import 'package:tes/services/api_service.dart';

class PagePhotosJson extends StatefulWidget {
  const PagePhotosJson({super.key});

  @override
  State<PagePhotosJson> createState() => _PagePhotosJsonState();
}

class _PagePhotosJsonState extends State<PagePhotosJson> {
  late Future<List<ModelPhotos>> futurePhotos;
  List<ModelPhotos> _photos = [];
  List<ModelPhotos> _filteredPhotos = [];
  TextEditingController txtSearch = TextEditingController();

  @override
  void initState() {
    super.initState();
    futurePhotos = ApiService.fetchDataPhotos();
    futurePhotos.then((data) {
      setState(() {
        _photos = data;
        _filteredPhotos = data; // awal tampil semua
      });
    });
  }

  void _search(String query) {
    setState(() {
      _filteredPhotos = _photos.where((p) =>
          p.title.toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photos Json"),
        backgroundColor: Colors.redAccent,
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
                labelText: "Search photo",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          // GridView hasil filter
          Expanded(
            child: FutureBuilder<List<ModelPhotos>>(
              future: futurePhotos,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text("Terjadi Kesalahan"));
                }

                if (_filteredPhotos.isEmpty) {
                  return const Center(child: Text("Data tidak ditemukan"));
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: _filteredPhotos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3 / 4,
                  ),
                  itemBuilder: (context, index) {
                    final photo = _filteredPhotos[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PagePhotoDetail(photo: photo),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(10),
                                ),
                                child: Image.network(
                                  photo!.randomImage, // tetap pakai photo!
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10),
                              child: Text(
                                photo.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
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
