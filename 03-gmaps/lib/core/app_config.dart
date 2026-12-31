abstract final class AppConfig {
  static const String appBarTitle = "GMAPS";
  static const String alertDialogTitle = "Add title";
  static const String textFieldHintText = "marker name?";
  static const ({double latitude, double longitude, double zoom})
  cameraPosition = (latitude: -34.94747, longitude: -54.93382, zoom: 15);
  static const String markerId = "Punta del Este";
  static const ({String cancel, String save}) buttonAction = (
    cancel: "Cancel",
    save: "Save",
  );
}
