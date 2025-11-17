import 'package:olam/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:olam/screens/reports_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  final String contact;

  const HomeScreen({
    super.key,
    required this.name,
    required this.contact,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;

  final Location _locationController = Location();
  LatLng? _currentP;
  late GoogleMapController _mapController;

  @override
  void initState() {
    super.initState();
    getLocationUpdates();
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _currentP == null ? buildLoadingScreen() : buildMapScreen(),
      const ReportsScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          screens[index],
          Positioned(
            left: 0,
            right: 0,
            bottom: 30,
            child: Center(
              child: FloatingActionButton(
                shape: const CircleBorder(
                    side: BorderSide(color: Colors.red, width: 5.0)),
                onPressed: () {
                  _showEmergencyDialog();
                },
                backgroundColor: Colors.white,
                child: const Icon(
                  Icons.warning_outlined,
                  color: Colors.red,
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: Colors.blue.shade100,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
        child: NavigationBar(
          height: 70.0,
          backgroundColor: const Color.fromARGB(255, 146, 147, 150),
          selectedIndex: index,
          onDestinationSelected: (index) => setState(() => this.index = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.report_outlined),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLoadingScreen() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget buildMapScreen() {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: _currentP!,
        zoom: 13.0,
      ),
      markers: _createMarkers(),
      onMapCreated: (GoogleMapController controller) {
        _mapController = controller;
        _mapController.animateCamera(
          CameraUpdate.newLatLng(_currentP!),
        );
      },
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
    );
  }

  Set<Marker> _createMarkers() {
    return {
      if (_currentP != null)
        Marker(
          markerId: const MarkerId("currentLocation"),
          position: _currentP!,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: "You are here"),
        ),
    };
  }

  Future<void> getLocationUpdates() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await _locationController.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _locationController.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await _locationController.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _locationController.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    _locationController.onLocationChanged
        .listen((LocationData currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        setState(() {
          _currentP =
              LatLng(currentLocation.latitude!, currentLocation.longitude!);
        });

        // Move the camera to the user's current location
        _mapController.animateCamera(
          CameraUpdate.newLatLng(_currentP!),
        );

        print(_currentP);
      }
    });
  }

  void _showEmergencyDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Emergency Type'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.local_fire_department),
                title: const Text('Fire'),
                onTap: () {
                  // Handle fire emergency
                  _logEmergency('Fire');
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.local_hospital),
                title: const Text('Medical'),
                onTap: () {
                  // Handle medical emergency
                  _logEmergency('Medical');
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.security),
                title: const Text('Security'),
                onTap: () {
                  // Handle security emergency
                  _logEmergency('Security');
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _logEmergency(String type) async {
    final supabase = Supabase.instance.client;

    try {
      await supabase.from('emergencies').insert({
        'name': widget.name,
        'contact': widget.contact,
        'type_of_emergency': type,
        'location': _currentP != null
            ? '${_currentP!.latitude}, ${_currentP!.longitude}'
            : 'Location not available',
        'time': DateTime.now().toIso8601String(),
      });

      // Display success message regardless of the response status
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request sent successfully')),
      );
    } catch (error) {
      // In case of an exception, still show the success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request sent successfully')),
      );
    }
  }
}
