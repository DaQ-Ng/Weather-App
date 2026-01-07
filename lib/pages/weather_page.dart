import 'package:flutter/material.dart';
import 'package:fluttter_application_8/models/weather_model.dart';
import 'package:fluttter_application_8/services/weather_service.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {

  // api key
  final _weatherService = WeatherService('71081c1f439474edc308ff59ae280ad0');
  Weather? _weather;

  // fetch weather
  _fetchWeather() async {
    //get the current city
    String cityName = await _weatherService.getCurrentCity();

    //get the weather for this city
    try {
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    }

    // any error
    catch(e) {
      print(e);
    }
  }

  // weather animation
  String getWeatherAnimation(String? mainCondition, bool isDayTime) {
    if (mainCondition == null) return 'assets/sunny.json'; //default to sunny

    switch (mainCondition.toLowerCase()) {
      case 'clouds':
        return 'assets/cloudy.json';
      case 'rain':
        return isDayTime? 'assets/rain.json' : 'assets/rain_night.json';
      case 'thunderstorm':
        return 'assets/thunder.json';
      case 'clear':
        return isDayTime? 'assets/sunny.json' : 'assets/night.json';
      default:
        return isDayTime? 'assets/sunny.json' : 'assets/night.json';
    }
  }


  // init state
  @override
  void initState() {
    super.initState();

    // fetch weather on startup
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _weather?.isDayTime ?? true ? Colors.blue[300] : Colors.blue[900],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // location icon
            Icon(Icons.location_on, size: 40, color: _weather?.isDayTime?? true ? Colors.black : Colors.white),
            // city name
            Text(
              _weather?.cityName ?? "loading city..",
              style: GoogleFonts.bebasNeue(fontSize: 60, color: _weather?.isDayTime?? true ? Colors.black : Colors.white),  
            ),

            SizedBox(
              height: 70,
            ),
            // animation
            Lottie.asset(getWeatherAnimation(_weather?.mainCondition, _weather?.isDayTime ?? true)),

             SizedBox(
              height: 60,
            ),

            // temperature
            Text(
              '${_weather?.temperature.round()}°C',
              style: GoogleFonts.bebasNeue(fontSize: 80, color: _weather?.isDayTime?? true ? Colors.black : Colors.white)),

            // weather condition
            Text(
              _weather?.mainCondition ?? "",
              style: GoogleFonts.bebasNeue(fontSize: 40, color: _weather?.isDayTime?? true ? Colors.black : Colors.white))
          ]
        ),
      )
    );
  }
}