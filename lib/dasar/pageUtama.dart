import 'package:flutter/material.dart';
import 'package:tes/pages/Page_Gambar1.dart';
import 'package:tes/pages/Page_gambar2.dart';
import 'package:tes/pages/form_register.dart';
import 'package:tes/pages/page_home_movie.dart';
import 'package:tes/pages/page_list_berita.dart';
import 'package:tes/pages/page_listview_dart.dart';
import 'package:tes/pages/page_maps.dart';
import 'package:tes/pages/page_movie_grid.dart';
import 'package:tes/pages/page_photos_json.dart';
import 'package:tes/pages/page_row_column_dart.dart';
import 'package:tes/pages/page_search_listview.dart';
import 'package:tes/pages/page_simple_form_dart.dart';
import 'package:tes/pages/page_users.json.dart';
import 'package:tes/pages/pages_stack_dart.dart';

class PageUtama extends StatelessWidget {
  const PageUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("MI 2 A PNP",
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white

          ),

        ),
        backgroundColor: Colors.deepOrange,
      ),
      drawer: SizedBox(
        width: 250,
        child: Drawer(
          child: ListView(
            children: [
              UserAccountsDrawerHeader(accountName: Text("farhad"),
                accountEmail: Text("farhad@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  radius: 55,
                  child: Icon(
                    Icons.person,
                    color: Colors.green,
                    size: 65,
                  ),
                ),
              ),

              ListTile(
                title: Text("Photo 1"),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar1())
                  );
                },
              ),

              ListTile(
                title: Text("Photo 2"),
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar2())
                  );
                },
              )
            ],
          ),
        ),
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: Colors.lightBlue,
              borderRadius: BorderRadius.circular(10)
          ),
          child: Column(
            children: [
              SizedBox(height: 10,),
              Text('Selamat Datang di Apps Pertama MI 2A by Farhad Khan',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.lightBlue
                ),
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageRowColumnDart()));
                },
                child:Text("page row") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageSimpleFormDart()));
                },
                child:Text("page Simple") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagesStackDart()));
                },
                child:Text("page Stack") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageHomeMovie()));
                },
                child:Text("Page Movie") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageUsersJson()));
                },
                child:Text("Page Users") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageMovieGrid()));
                },
                child:Text("page Movie grid") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageListviewDart()));
                },
                child:Text("page list") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageMainMaps()));
                },
                child:Text("page Maps") ,

              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageSearchListview()));
                },
                child:Text("Page Search") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> FormRegister()));
                },
                child:Text("form register") ,
              ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagePhotosJson()));
                },
                child:Text("page Photo") ,
              ),
          SizedBox(height: 10,),
          MaterialButton(
            color: Colors.white,
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagecColumn()));
            },
            child:Text("page column") ,

          ),
              SizedBox(height: 10,),
              MaterialButton(
                color: Colors.white,
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageListBerita()));
                },
                child:Text("page list berita") ,
              )
            ],
          ),
        ),
      ),
    );
  }
}