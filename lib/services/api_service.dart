import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tes/models/model_photos.dart';
import 'package:tes/models/model_users.dart';
import 'package:tes/models/model_berita.dart';

class ApiService {
  static const String urlGetBerita = "http://10.20.31.40/berita_api/getBerita.php";
  static const String urlPhotos ="https://jsonplaceholder.typicode.com/photos";
  //
  static const String urlRegister = "http://10.20.31.40/berita_api/register.php";
  static const String urlLogin = "http://10.20.31.40/berita_api/login.php";

  static Future<List<ModelPhotos>> fetchDataPhotos() async{
    final response = await http.get(Uri.parse(urlPhotos));
    if(response.statusCode == 200){
      List jsonData = json.decode(response.body);
      return jsonData.take(50)
          .map((e) => ModelPhotos.fromJson(e))
          .toList();
    }else{
      throw Exception("Gagal Mengambil data");
   }

  }
  static const String urlUsers = "https://jsonplaceholder.typicode.com/users";

  static Future<List<ModelUsers>> fetchUsers() async {
    final response = await http.get(Uri.parse(urlUsers));

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((e) => ModelUsers.fromJson(e)).toList();
    } else {
      throw Exception("Gagal ambil users");
    }
  }
  static const String urlGambarBerita ="https://jsonplaceholder.typicode.com/gambar";
  static Future<List<Datum>> getDataBerita()async{
    final response = await http.get(Uri.parse(urlGetBerita));
    if(response.statusCode == 200){
      return modelBeritaFromJson(response.body).data;
    }else{
      throw Exception("Gagal Mengambil data");
    }

  }
}