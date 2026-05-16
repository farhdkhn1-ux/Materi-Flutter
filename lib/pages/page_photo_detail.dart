import 'package:flutter/material.dart';
import 'package:tes/models/model_photos.dart';

class PagePhotoDetail extends StatelessWidget {
  final ModelPhotos photo;

  const PagePhotoDetail({super.key, required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photo Detail"),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar utama
            Image.network(
              photo.randomImage,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.network(photo.randomImage, fit: BoxFit.cover);
              },
            ),
            // Judul foto
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                photo.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),
            ),
            // Informasi tambahan
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Album ID: ${photo.albumId}\nID: ${photo.id}",
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
