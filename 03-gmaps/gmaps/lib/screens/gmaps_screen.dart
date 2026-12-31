import 'package:gmaps/core/app_config.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:material_ui/material_ui.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? controller;
  final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(
      AppConfig.cameraPosition.latitude,
      AppConfig.cameraPosition.longitude,
    ),
    zoom: AppConfig.cameraPosition.zoom,
  );

  final Set<Marker> _markers = {
    Marker(
      markerId: MarkerId(AppConfig.markerId),
      position: LatLng(
        AppConfig.cameraPosition.latitude,
        AppConfig.cameraPosition.longitude,
      ),
      infoWindow: InfoWindow(title: "${AppConfig.markerId} marker"),
    ),
  };

  void addMarker(LatLng latLong) async {
    String? title = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        TextEditingController textController = TextEditingController();
        return AlertDialog(
          title: Text(AppConfig.alertDialogTitle),
          content: TextField(
            controller: textController,
            decoration: InputDecoration(hintText: AppConfig.textFieldHintText),
          ),
          actions: [
            TextButton(
              onPressed: () => {Navigator.of(context).pop(null)},
              child: Text(AppConfig.buttonAction.cancel),
            ),
            TextButton(
              onPressed: () => {Navigator.of(context).pop(textController.text)},
              child: Text(AppConfig.buttonAction.save),
            ),
          ],
        );
      },
    );
    if (title != null && title.isNotEmpty) {
      setState(() {
        _markers.add(
          Marker(
            markerId: MarkerId(latLong.toString()),
            position: latLong,
            infoWindow: InfoWindow(title: title),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppConfig.appBarTitle)),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (control) => controller = control,
        mapType: MapType.satellite,
        markers: _markers,
        onTap: (latLong) => addMarker(latLong),
      ),
    );
  }
}
