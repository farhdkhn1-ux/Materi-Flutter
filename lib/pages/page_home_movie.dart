import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:tes/models/movie.dart';
import 'package:tes/pages/page_detail_movie.dart';

class PageHomeMovie extends StatefulWidget {
  const PageHomeMovie({super.key});

  @override
  State<PageHomeMovie> createState() => _PageHomeMovieState();
}

class _PageHomeMovieState extends State<PageHomeMovie> {

   List<Movie> movies =[];

  @override
 void initState() {
    super.initState();
    loadMovies();
  }
  Future<void> loadMovies() async{
    final String response = await rootBundle.loadString("lib/data/movie.json");// pastikan udah di masukan di puspec yml
    final data = jsonDecode(response);

    setState(() {
      movies = List<Movie>.from(
        data.map((item) => Movie.fromJson(item))
      );
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("Movie App"),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context,index){
        final movie = movies[index];

        return ListTile(
          leading: Image.asset(movie.image, width: 50,),
          title: Text(movie.title),
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (_)=>
            PageDetailMovie(movie: movie)
            ));
          }
        );
    },
    ),
    );
  }
}
