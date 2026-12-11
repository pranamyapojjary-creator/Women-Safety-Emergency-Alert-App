import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:share_plus/share_plus.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() =>
      _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  Position? position;
  bool loading = false;
  String message = 'Location not fetched yet';

  Future<void> getLocation() async {
    setState(() {
      loading = true;
      message = 'Getting your location...';
    });

    try {
      bool enabled =
          await Geolocator.isLocationServiceEnabled();

      if (!enabled) {
        throw Exception('Please enable GPS on your phone.');
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission not granted.');
      }

      Position result =
          await Geolocator.getCurrentPosition();

      setState(() {
        position = result;
        message = 'Location found successfully!';
      });
    } catch (e) {
      setState(() {
        message = e.toString();
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  void shareLocation() {
    if (position == null) return;

    final link =
        'https://www.google.com/maps/search/?api=1&query=${position!.latitude},${position!.longitude}';

    Share.share(
      'My current location: $link',
      subject: 'Location sharing',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Location'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on,
                color: Colors.pink,
                size: 90,
              ),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
              ),
              if (position != null) ...[
                const SizedBox(height: 20),
                Text('Latitude: ${position!.latitude}'),
                Text('Longitude: ${position!.longitude}'),
              ],
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: loading ? null : getLocation,
                child: Text(
                  loading ? 'Please wait...' : 'Get My Location',
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed:
                    position == null ? null : shareLocation,
                icon: const Icon(Icons.share),
                label: const Text('Share My Location'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}