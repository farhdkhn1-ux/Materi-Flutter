import 'package:flutter/material.dart';
import 'package:tes/pages/page_detail_berita.dart';
import 'package:tes/services/api_service.dart';
import 'package:tes/models/model_berita.dart';
class PageListBerita extends StatefulWidget {
  const PageListBerita({super.key});

  @override
  State<PageListBerita> createState() => _PageListBeritaState();
}

class _PageListBeritaState extends State<PageListBerita> {
  late Future<List<Datum>> futureBerita;

  // untuk fitur search
  List<Datum> _allberitas = [];
  List<Datum> _filteredberitas = [];

  final TextEditingController _searchController = TextEditingController();

// get data bg
  @override
  void initState() {
    super.initState();
    futureBerita = ApiService.getDataBerita();
  }

  //cancel search
  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
  }

  // di panggil setiap users mengetik di search bar

  void _onSearchBar(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredberitas = List.from(_allberitas);
      } else {
        _filteredberitas = _allberitas.where((berita) {
          return berita.judul.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text ('list berita'),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<List<Datum>>(
          future: futureBerita,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Data tidak ditemukan"));
            }
            if (_allberitas.isEmpty) {
              _allberitas = snapshot.data!;
              _filteredberitas = List.from(_allberitas);
            }
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: _searchController,
                    onChanged: _onSearchBar,
                    decoration: InputDecoration(
                      hintText: "Cari berita...",
                      prefixIcon:
                      const Icon(Icons.search, color: Colors.green),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchBar('');
                        },
                      )
                          : null,
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        const BorderSide(color: Colors.green, width: 2),
                      ),
                    ),
                  ),
                ),
                if (_searchController.text.isNotEmpty)
                  Padding(padding: EdgeInsetsGeometry.only(left: 16, bottom: 8),
                    child: Text("${_filteredberitas.length} berita ditemukan"),
                  ),
                Expanded(
                  child: _filteredberitas.isEmpty
                      ? const Center(child: Text("Berita tidak ditemukan"))
                      : RefreshIndicator(
                    color: Colors.green,
                    onRefresh: () async {
                      setState(() {
                        _allberitas.clear();
                        futureBerita = ApiService.getDataBerita();
                      });
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      itemCount: _filteredberitas.length,
                      itemBuilder: (context, index) {
                        return _buildBeritaCard(
                            _filteredberitas[index]);
                      },
                    ),
                  ),
                ),

              ],
            );
          }
      ),
    );
  }

  Widget _buildBeritaCard(Datum berita) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10)),
      elevation: 4,
      margin: EdgeInsetsGeometry.only(bottom: 12),
      child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PageDetailBerita(berita: berita),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                child: Image.network(
                  "http://10.20.27.68/berita_api/gambar/${berita.gambarBerita}",
                  webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12),
                child: Text(berita.judul, maxLines: 2,),
              )
            ],
          )
      ),
    );
  }
}

