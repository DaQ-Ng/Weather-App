class Weather {
  final String cityName;
  final double temperature;
  final String mainCondition;
  final int dt;
  final int timezone;
  final int sunrise;
  final int sunset;

  Weather({
    required this.cityName, 
    required this.temperature, 
    required this.mainCondition,
    required this.dt,
    required this.timezone,
    required this.sunrise,
    required this.sunset
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'].toDouble(),
      mainCondition: json['weather'][0]['main'],
      dt: json['dt'],
      timezone: json['timezone'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset']
    );  
  }

  bool get isDayTime {
    final currentTime = DateTime.fromMillisecondsSinceEpoch(
      dt * 1000,
      isUtc: true,
    ).add(Duration(seconds: timezone));

    final sunriseTime = DateTime.fromMillisecondsSinceEpoch(
      sunrise * 1000,
      isUtc: true,
    ).add(Duration(seconds: timezone));

    final sunsetTime = DateTime.fromMillisecondsSinceEpoch(
      sunset * 1000,
      isUtc: true,
    ).add(Duration(seconds: timezone));

    return currentTime.isAfter(sunriseTime) && currentTime.isBefore(sunsetTime);
  }
}