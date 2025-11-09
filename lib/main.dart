import 'package:flutter/material.dart';
import 'weather_model.dart';
import 'my_rest_api.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'CIS 3334 Weather App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  late Future<List<ListElement>> futureWeatherForecast;

Widget weatherTile (ListElement ListElement) {
  //print ("Inside weatherTile and setting up tile for position ${position}");
  return ListTile(
    leading: weatherImage(ListElement.weather[0].main),
    title: Text('Temperature will be ${ListElement.main.tempMax.toString()}'),
    subtitle: Text('${ListElement.weather[0].description}'),
  );  // ListTile
}

Widget weatherImage(String weatherDescription) {
  final _imageMap = {
    "Clear": 'graphics/sun.png',
    "Clouds": 'graphics/cloud.png',
    "Rain": 'graphics/rain.png',
    "Drizzle": 'graphics/rain.png',
    "Thunderstorm": 'graphics/thunderstorm.png',
    "Snow": 'graphics/snow.png',
    "Mist": 'graphics/fog.png',
    "Fog": 'graphics/fog.png',
    "Haze": 'graphics/fog.png'
  };
  
  String imagePath = _imageMap[weatherDescription] ?? 'graphics/sun.png';
  return Image(image: AssetImage(imagePath));
}

   @override
  initState() {
    super.initState();
    futureWeatherForecast = fetchListElement(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: FutureBuilder<List<ListElement>>(
        future: futureWeatherForecast,
        builder: (context, snapshot) {
          if (snapshot.data == null || !snapshot.hasData) {
            debugPrint('project snapshot data is: ${snapshot.data}');
            return Container();
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              ListElement dayWeather = snapshot.data![index];
              return Card(
                child: weatherTile(dayWeather),
              );
            },
          );
        }
      ),
    );
  }
}