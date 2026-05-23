import 'package:flutter/material.dart';
import 'package:tes/pages/Page_Gambar1.dart';
import 'package:tes/pages/Page_gambar2.dart';
import 'package:tes/pages/form_register.dart';
import 'package:tes/pages/page_home_movie.dart';
import 'package:tes/pages/page_list_berita.dart';
import 'package:tes/pages/page_listview_dart.dart';
import 'package:tes/pages/page_login.dart';
import 'package:tes/pages/page_maps.dart';
import 'package:tes/pages/page_movie_grid.dart';
import 'package:tes/pages/page_photos_json.dart';
import 'package:tes/pages/page_register.dart';
import 'package:tes/pages/page_row_column_dart.dart';
import 'package:tes/pages/page_search_listview.dart';
import 'package:tes/pages/page_simple_form_dart.dart';
import 'package:tes/pages/page_users.json.dart';
import 'package:tes/pages/pages_stack_dart.dart';

class PageUtama extends StatelessWidget {
  const PageUtama({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {'label': 'Page Row', 'icon': Icons.view_column_outlined, 'color': Colors.orange, 'page': const PageRowColumnDart()},
      {'label': 'Simple Form', 'icon': Icons.article_outlined, 'color': Colors.blue, 'page': const PageSimpleFormDart()},
      {'label': 'Page Stack', 'icon': Icons.layers_outlined, 'color': Colors.purple, 'page': const PagesStackDart()},
      {'label': 'Page Movie', 'icon': Icons.movie_outlined, 'color': Colors.red, 'page': const PageHomeMovie()},
      {'label': 'Page Users', 'icon': Icons.people_outlined, 'color': Colors.teal, 'page': const PageUsersJson()},
      {'label': 'Movie Grid', 'icon': Icons.grid_view_outlined, 'color': Colors.indigo, 'page': const PageMovieGrid()},
      {'label': 'Page List', 'icon': Icons.list_outlined, 'color': Colors.amber, 'page': const PageListviewDart()},
      {'label': 'Page Maps', 'icon': Icons.map_outlined, 'color': Colors.green, 'page': const PageMainMaps()},
      {'label': 'Page Search', 'icon': Icons.search_outlined, 'color': Colors.cyan, 'page': const PageSearchListview()},
      {'label': 'Form Register', 'icon': Icons.app_registration_outlined, 'color': Colors.pink, 'page': const FormRegister()},
      {'label': 'Page Photo', 'icon': Icons.photo_library_outlined, 'color': Colors.deepPurple, 'page': const PagePhotosJson()},
      {'label': 'Page Column', 'icon': Icons.view_agenda_outlined, 'color': Colors.lightGreen, 'page': const PagecColumn()},
      {'label': 'List Berita', 'icon': Icons.newspaper_outlined, 'color': Colors.brown, 'page': const PageListBerita()},
      {'label': 'Register', 'icon': Icons.person_add_outlined, 'color': Colors.deepOrange, 'page': const PageRegister()},
      {'label': 'Login', 'icon': Icons.login_outlined, 'color': Colors.blue, 'page': const PageLogin()},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("MI 2A PNP", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            Text("by Farhad Khan", style: TextStyle(color: Colors.white70, fontSize: 11)),
          ],
        ),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: SizedBox(
        width: 250,
        child: Drawer(
          child: ListView(
            children: [
              const UserAccountsDrawerHeader(
                accountName: Text("farhad"),
                accountEmail: Text("farhad@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  child: Icon(Icons.person, color: Colors.green, size: 40),
                ),
              ),
              ListTile(title: const Text("Photo 1"), leading: const Icon(Icons.image_outlined),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PageGambar1()))),
              ListTile(title: const Text("Photo 2"), leading: const Icon(Icons.image_outlined),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PageGambar2()))),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          // Greeting banner
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Selamat Datang 👋", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text("Apps Pertama MI 2A", style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          // Grid menu
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.95,
              ),
              itemCount: menus.length,
              itemBuilder: (context, index) {
                final menu = menus[index];
                final color = menu['color'] as Color;
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => menu['page'] as Widget)),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 48, height: 48,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(menu['icon'] as IconData, color: color, size: 26),
                        ),
                        const SizedBox(height: 8),
                        Text(menu['label'] as String,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:tes/pages/Page_Gambar1.dart';
// import 'package:tes/pages/Page_gambar2.dart';
// import 'package:tes/pages/form_register.dart';
// import 'package:tes/pages/page_home_movie.dart';
// import 'package:tes/pages/page_list_berita.dart';
// import 'package:tes/pages/page_listview_dart.dart';
// import 'package:tes/pages/page_login.dart';
// import 'package:tes/pages/page_maps.dart';
// import 'package:tes/pages/page_movie_grid.dart';
// import 'package:tes/pages/page_photos_json.dart';
// import 'package:tes/pages/page_register.dart';
// import 'package:tes/pages/page_row_column_dart.dart';
// import 'package:tes/pages/page_search_listview.dart';
// import 'package:tes/pages/page_simple_form_dart.dart';
// import 'package:tes/pages/page_users.json.dart';
// import 'package:tes/pages/pages_stack_dart.dart';
//
// class PageUtama extends StatelessWidget {
//   const PageUtama({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("MI 2 A PNP",
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.white
//
//           ),
//
//         ),
//         backgroundColor: Colors.deepOrange,
//       ),
//       drawer: SizedBox(
//         width: 250,
//         child: Drawer(
//           child: ListView(
//             children: [
//               UserAccountsDrawerHeader(accountName: Text("farhad"),
//                 accountEmail: Text("farhad@gmail.com"),
//                 currentAccountPicture: CircleAvatar(
//                   radius: 55,
//                   child: Icon(
//                     Icons.person,
//                     color: Colors.green,
//                     size: 65,
//                   ),
//                 ),
//               ),
//
//               ListTile(
//                 title: Text("Photo 1"),
//                 onTap: (){
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar1())
//                   );
//                 },
//               ),
//
//               ListTile(
//                 title: Text("Photo 2"),
//                 onTap: (){
//                   Navigator.push(context, MaterialPageRoute(builder: (context)=> PageGambar2())
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       ),
//       body: Center(
//         child: Container(
//           width: double.infinity,
//           height: double.infinity,
//           margin: EdgeInsets.all(20),
//           padding: EdgeInsets.all(10),
//           decoration: BoxDecoration(
//               color: Colors.lightBlue,
//               borderRadius: BorderRadius.circular(10)
//           ),
//           child: Column(
//             children: [
//               SizedBox(height: 10,),
//               Text('Selamat Datang di Apps Pertama MI 2A by Farhad Khan',
//                 style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                     color: Colors.lightBlue
//                 ),
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageRowColumnDart()));
//                 },
//                 child:Text("page row") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageSimpleFormDart()));
//                 },
//                 child:Text("page Simple") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagesStackDart()));
//                 },
//                 child:Text("page Stack") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageHomeMovie()));
//                 },
//                 child:Text("Page Movie") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageUsersJson()));
//                 },
//                 child:Text("Page Users") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageMovieGrid()));
//                 },
//                 child:Text("page Movie grid") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageListviewDart()));
//                 },
//                 child:Text("page list") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageMainMaps()));
//                 },
//                 child:Text("page Maps") ,
//
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageSearchListview()));
//                 },
//                 child:Text("Page Search") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> FormRegister()));
//                 },
//                 child:Text("form register") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagePhotosJson()));
//                 },
//                 child:Text("page Photo") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PagecColumn()));
//                 },
//                 child:Text("page column") ,
//
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageListBerita()));
//                 },
//                 child:Text("page list berita") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageRegister()));
//                 },
//                 child:Text("page Register") ,
//               ),
//               SizedBox(height: 10,),
//               MaterialButton(
//                 color: Colors.white,
//                 onPressed: (){
//                   Navigator.push(context, MaterialPageRoute(builder:  ( context)=> PageLogin()));
//                 },
//                 child:Text("page Login") ,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }