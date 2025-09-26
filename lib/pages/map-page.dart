import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text(
          "VDS",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Text(
            "MAPA",
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
        actions: [
          const Padding(padding: EdgeInsets.only(right: 12)),
          Row(
            children: [
              Icon(
                Icons.notifications,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              const SizedBox(width: 12),
              Icon(
                Icons.account_circle_sharp,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ],
          ),
        ],
      ),
      body: const GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(-28.232667, -52.381083),
          zoom: 14,
        ),
      ),
    );
  }
}
