import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PageMapsMulti extends StatefulWidget {
  const PageMapsMulti({super.key});

  @override
  State<PageMapsMulti> createState() => _PageMapsMultiState();
}

class _PageMapsMultiState extends State<PageMapsMulti> {
  final Set<Marker> _markers = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _markers.add(
      Marker(
        markerId: const MarkerId("PNP"),
        position: const LatLng(-0.9123423046681882, 100.46566949469042),
        infoWindow: const InfoWindow(title: "Kampus PNP"),
      ),
    );

    _markers.add(
      Marker(
        markerId: const MarkerId("Unand"),
        position: const LatLng(-0.9151340518708415, 100.45821318469463),
        infoWindow: const InfoWindow(title: "Kampus Unand"),
      ),
    );
  }


    @override
    Widget build(BuildContext context) {
      return GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(-0.9123423046681882, 100.46566949469042),
          zoom: 15,
        ),
        mapType: MapType.hybrid,
        markers: _markers,
      );
    }
  }