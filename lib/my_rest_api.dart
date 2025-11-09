 import 'weather_model.dart';
 import 'package:http/http.dart' as http;

 
  Future<List<ListElement>> fetchListElement() async {
    final response = await http
        .get(Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=duluth&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7'));
    if (response.statusCode == 200) {
      final weather = weatherFromJson(response.body);
      return weather.list; 
    } else {
      throw Exception('Failed to load teams');
    }
  }