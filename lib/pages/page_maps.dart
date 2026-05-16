import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tes/pages/Page_Maps_Hybrid.dart';
import 'package:tes/pages/Page_Maps_Multi.dart';
import 'package:tes/pages/Page_Maps_Normal.dart';
import 'package:tes/pages/Page_Maps_Terrain.dart';

import 'package:tes/pages/Page_Maps_dua.dart';

class PageMaps extends StatelessWidget {
  const PageMaps({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Maps'), backgroundColor: Colors.green),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(-0.9143211, 100.466),
          zoom: 17,
        ),
      ),
    );
  }
}

class PageMainMaps extends StatelessWidget {
  const PageMainMaps({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Main Maps'), backgroundColor: Colors.green),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMaps()),
                );
              },
              child: Text('Maps Pertama'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMapsDua()),
                );
              },
              child: Text('Maps Kedua'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMapsNormal()),
                );
              },
              child: Text('Maps Normal'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMapsHybrid()),
                );
              },
              child: Text('Maps Hybrid'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMapsTerrain()),
                );
              },
              child: Text('Maps Terrain'),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PageMapsMulti()),
                );
              },
              child: Text('Maps Multi'),
            ),
          ],
        ),
      ),
    );
  }
}