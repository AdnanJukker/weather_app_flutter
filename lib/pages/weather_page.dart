import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {

  //api key 
  final _weatherService = WeatherService('9b5894241fdff2a3d44fb70bc4dd1d38');
  Weather? _weather;
  //fetch weather 
  _fetchWeather()async{
    //get the current city 
    String cityName = await _weatherService.getCurrentCity();

    //get the weather for city 
    try{
      final weather = await _weatherService.getWeather(cityName);
      setState(() {
        _weather = weather;
      });
    }

    //any errors 

    catch(e){
      print(e);
    }
  }
  //weather animations 
  String gerWeatherAnimation(String? mainCondition){
    if(mainCondition == null) return 'asset/sun.json';// default weather sunny 

    switch (mainCondition.toLowerCase()){
      case 'clouds':
      case 'mist':
      case 'haze':
      case 'fog':
      case 'dust':
        return 'assets/windy.json';
      case 'rain':
      case 'drizzle':
      case 'shower':
        return 'assets/partlyShower.json';
      case 'thunder':
        return 'assets/storm.json';
      case 'clear':
        return 'assets/sunny.json'; 
      default:
        return 'assets/sun.json';
      }
  }

  //init state
  @override
  void initState() {
    super.initState();

    //fetch the weather on startup 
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
            Text(_weather?.cityName??"loading city.."),
            //animation 
            Lottie.asset(gerWeatherAnimation(_weather?.mainCondition)),
            //temperature
            Text('${_weather?.temperature}C'),
            //condition
            Text(_weather?.mainCondition??""),
          ],
        ),
      ),
    );
  }
}