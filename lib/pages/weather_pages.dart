import 'package:flutter/material.dart';
import 'package:weatherapp/models/weather_model.dart';
import 'package:weatherapp/services/weather_service.dart';
//import 'package:weatherapp/assets';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  //api key
  final _weatherService = WeatherService('23474f85c62938615d08f2d30942d65e');
  Weather? _weather;

  //fetch weather
  _fetchWeather() async {
    //cityname
    String cityName = await _weatherService.getCurrentCity();

    //city weather
    try {
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    }
    //any error
    catch (e) {
      print(e);
    }
  }

  //weather animation

  //init state
  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //city name
            Text(_weather?.cityName ?? "loading city..."),
            //animation
            //Lottie.assets('assets/cloud.json'),
            //temperature
            Text('${_weather?.temperature}°C'),
          ],
        ),
      ),
    );
  }
}
