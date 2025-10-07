import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class MapScreen extends StatefulWidget {
  final String destination;
  const MapScreen({super.key ,required this.destination});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller = Completer();
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();

  bool _useCurrentLocation = false;
  bool showMapOnly = false;
  @override
  void initState() {
    super.initState();
    _endController.text = widget.destination;

    // Optionally, you can start drawing the route immediately if using current location.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleSearch();
    });
  }
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};
  double? _distance;

  LatLng? _startLatLng;
  LatLng? _endLatLng;

  final String _googleApiKey = "AIzaSyDW1J_bEun2QBhZ5EwF_ZPngQIiGPlU6fQ";

  Future<void> _checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showErrorMessage('Please enable location services.');
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        _showErrorMessage('Location permissions are denied.');
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      _showErrorMessage(
          'Location permissions are permanently denied. Please enable them in settings.');
    }
  }

  Future<LatLng?> _getCurrentLocation() async {
    try {
      await _checkLocationPermission();
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      return LatLng(position.latitude, position.longitude);
    } catch (e) {
      _showErrorMessage('Error getting location: $e');
      return null;
    }
  }

  Future<LatLng?> _getLatLngFromAddress(String address) async {
    final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(address)}&key=$_googleApiKey');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['status'] == 'OK') {
        final location = data['results'][0]['geometry']['location'];
        return LatLng(location['lat'], location['lng']);
      }
    }
    return null;
  }

  Future<void> _drawRoute() async {
    if (_startLatLng == null || _endLatLng == null) return;

    final url = Uri.parse(
        'https://maps.googleapis.com/maps/api/directions/json?origin=${_startLatLng!.latitude},${_startLatLng!.longitude}&destination=${_endLatLng!.latitude},${_endLatLng!.longitude}&key=$_googleApiKey');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['status'] == 'OK' && data['routes'].isNotEmpty) {
        final points = data['routes'][0]['overview_polyline']['points'];
        final List<LatLng> routePoints = _decodePolyline(points);

        setState(() {
          _polylines.clear();
          _polylines.add(Polyline(
            polylineId: const PolylineId('route'),
            points: routePoints,
            color: Colors.blue,
            width: 5,
          ));

          _distance = _calculateDistanceInKm(_startLatLng!, _endLatLng!);
        });

        final GoogleMapController controller = await _controller.future;
        _zoomToFitRoute(controller, _startLatLng!, _endLatLng!);
      } else {
        _showErrorMessage('No route found!');
      }
    } else {
      _showErrorMessage('Failed to load directions!');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return points;
  }

  double _calculateDistanceInKm(LatLng start, LatLng end) {
    const double R = 6371;
    double dLat = _degreesToRadians(end.latitude - start.latitude);
    double dLon = _degreesToRadians(end.longitude - start.longitude);
    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(start.latitude)) *
            cos(_degreesToRadians(end.latitude)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _degreesToRadians(double degree) {
    return degree * pi / 180;
  }

  Future<void> _zoomToFitRoute(
      GoogleMapController controller, LatLng from, LatLng to) async {
    LatLngBounds bounds;

    if (from.latitude > to.latitude) {
      bounds = LatLngBounds(southwest: to, northeast: from);
    } else {
      bounds = LatLngBounds(southwest: from, northeast: to);
    }

    controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _handleSearch() async {
    LatLng? startLatLng;

    if (_useCurrentLocation) {
      startLatLng = await _getCurrentLocation();
    } else {
      final startAddress = _startController.text.trim();
      if (startAddress.isEmpty) {
        _showErrorMessage('Please enter a starting location.');
        return;
      }
      startLatLng = await _getLatLngFromAddress(startAddress);
    }

    final endAddress = _endController.text.trim();
    if (endAddress.isEmpty) {
      _showErrorMessage('Please enter a destination location.');
      return;
    }

    final endLatLng = await _getLatLngFromAddress(endAddress);

    if (startLatLng == null || endLatLng == null) {
      _showErrorMessage('Could not find one of the addresses.');
      return;
    }

    setState(() {
      _startLatLng = startLatLng;
      _endLatLng = endLatLng;

      _markers.clear();
      _markers.add(Marker(
        markerId: const MarkerId('start'),
        position: _startLatLng!,
        infoWindow: const InfoWindow(title: 'Start'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ));
      _markers.add(Marker(
        markerId: const MarkerId('end'),
        position: _endLatLng!,
        infoWindow: const InfoWindow(title: 'Destination'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ));
    });

    await _drawRoute();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Finder',style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 100, 153, 246),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _startController,
                        decoration: InputDecoration(
                          hintText: 'Choose starting point',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () async {
                        setState(() {
                          _useCurrentLocation = true;
                        });
                        LatLng? currentLocation = await _getCurrentLocation();
                        if (currentLocation != null) {
                          setState(() {
                            _startLatLng = currentLocation;
                            _startController.text = 'Your location';
                          });
                        }
                      },
                      child:const Column(
                        children: [
                          Icon(Icons.my_location, color: Colors.blue),
                          Text('Your location', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 295,
                  child: TextField(
                    controller: _endController,
                    decoration: InputDecoration(
                      hintText: 'Choose destination',
                      prefixIcon:const Icon(Icons.place),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                      await _handleSearch();
                      setState(() {
                        showMapOnly = true; // ✅ Show only the map after finding the route
                      });
                    },
                  child: const Text('Find Route'),
                )
              ],
            ),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(
                target: LatLng(18.5204, 73.8567),
                zoom: 13,
              ),
              markers: _markers,
              polylines: _polylines,
              onMapCreated: (controller) => _controller.complete(controller),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              onTap: (LatLng tappedPoint) async {
                if (_startLatLng == null) {
                  setState(() {
                    _startLatLng = tappedPoint;
                    _startController.text =
                        'Lat: ${tappedPoint.latitude}, Lng: ${tappedPoint.longitude}';
                  });
                } else if (_endLatLng == null) {
                  setState(() {
                    _endLatLng = tappedPoint;
                    _endController.text =
                        'Lat: ${tappedPoint.latitude}, Lng: ${tappedPoint.longitude}';
                  });
                }
              },
            ),
          ),
          if (_distance != null)
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                "Distance: ${_distance!.toStringAsFixed(2)} km",
                style: const TextStyle(fontSize: 16),
              ),
            ),
        ],
      ),
    );
  }
}
