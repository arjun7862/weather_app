class CityLocation {
  final String name;
  final double lat;
  final double lon;

  const CityLocation(this.name, this.lat, this.lon);
}

const cities = [
  CityLocation('Jaipur', 26.9124, 75.7873),
  CityLocation('Gandhinagar', 23.2156, 72.6369),
  CityLocation('Ahmedabad', 23.0225, 72.5714),
  CityLocation('Delhi', 28.7041, 77.1025),
  CityLocation('Bangalore', 12.9716, 77.5946),
];