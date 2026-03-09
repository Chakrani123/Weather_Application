// ignore_for_file: strict_top_level_inference

import 'package:flutter/material.dart';
import 'weather_service.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _WeatherScreenState createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  final TextEditingController controller = TextEditingController();
  final WeatherService service = WeatherService();

  // ignore: prefer_typing_uninitialized_variables
  var weatherData;

  Future<void> getWeather() async {
    var data = await service.getWeather(controller.text);

    setState(() {
      weatherData = data;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Weather App"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Enter City",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: getWeather,
              child: Text("Search"),
            ),

            SizedBox(height: 20),

            if(weatherData != null)
              Column(
                children: [

                  Text(
                    weatherData["name"],
                    style: TextStyle(fontSize: 30),
                  ),

                  Text(
                    "${weatherData["main"]["temp"]} °C",
                    style: TextStyle(fontSize: 40),
                  ),

                  Text(
                    weatherData["weather"][0]["description"],
                    style: TextStyle(fontSize: 20),
                  ),

                ],
              )

          ],
        ),
      ),
    );
  }
}