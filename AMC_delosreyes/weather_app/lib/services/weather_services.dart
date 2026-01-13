import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherServices {

  static const string apikey = '';
  static const string baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getweather(string cityName) async {
  try {
    final string url = '$baseUrl?q=$cityName&appid=$apkey&units=metric';

    final http.Response response = await http.get(uri.parse(url));

    if (response.statusCode==200) {
      final map<string, dynamic> data = json.decode(response.body);
      return Weather.fromJson(data);
    }else if (response.statuscode == 404) {
      throw Exception('city not found');
    }else {
      throw Exception('Failed')
    }
    }
  }
}