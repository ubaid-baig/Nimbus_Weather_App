import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {

  final MapController _mapController = MapController();

  LatLng? _currentLocation;
  List<LatLng> _stopPoints = [];

  bool _isLoading = false;

  Future<Position> _determinePosition() async {

    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied.',
      );
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<void> _goToCurrentLocation() async {

    setState(() {
      _isLoading = true;
    });

    try {
      Position position = await _determinePosition();

      LatLng currentLocation = LatLng(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      setState(() {
        _currentLocation = currentLocation;
      });

      _mapController.move(currentLocation, 16);

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );

    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterMap(
        mapController: _mapController,

        options: MapOptions(
          initialCenter: const LatLng(24.860966, 66.990501),
          initialZoom: 12,
          minZoom: 8,
          maxZoom: 24,

          onTap: (tapPosition, location) {

            setState(() {
              _stopPoints.add(location);
            });

            print("TAPPED LATLNG ===> $location");
            print("STOP POINTS ===> $_stopPoints");
          },
        ),

        children: [

          TileLayer(
            urlTemplate:
            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ),

          MarkerLayer(
            markers: [

              Marker(
                point: LatLng(24.9864371, 67.0631931),
                child: GestureDetector(
                  onTap: () {
                    print(LatLng(24.9864371, 67.0631931));
                  },
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 40,
                  ),
                ),
              ),

              if (_currentLocation != null)
                Marker(
                  point: _currentLocation!,
                  child: GestureDetector(
                    onTap: () {
                      print(_currentLocation);
                    },
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.blue,
                      size: 35,
                    ),
                  ),
                ),
            ],
          ),

          PolylineLayer(
            polylines: [
              if (_currentLocation != null && _stopPoints.isNotEmpty)
                Polyline(
                  points: [
                    _currentLocation!,
                    ..._stopPoints,
                    _currentLocation!,
                  ],
                  strokeWidth: 4,
                  color: Colors.blue,
                ),
            ],
          ),

          RichAttributionWidget(
            attributions: [
              TextSourceAttribution(
                'OpenStreetMap contributors',
                onTap: () => launchUrl(
                  Uri.parse(
                    'https://openstreetmap.org/copyright',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          FloatingActionButton(
            heroTag: 'zoomIn',
            mini: true,
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom + 1,
              );
            },
            child: const Icon(Icons.add),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'zoomOut',
            mini: true,
            onPressed: () {
              _mapController.move(
                _mapController.camera.center,
                _mapController.camera.zoom - 1,
              );
            },
            child: const Icon(Icons.remove),
          ),

          const SizedBox(height: 10),

          FloatingActionButton(
            heroTag: 'currentLocation',
            onPressed: _isLoading ? null : _goToCurrentLocation,

            child: _isLoading
                ? const SizedBox(
              height: 22,
              width: 22,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : const Icon(Icons.my_location),
          ),
        ],
      ),
    );
  }
}
