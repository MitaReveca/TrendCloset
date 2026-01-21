import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hello_world1/const.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final WeatherFactory wf = WeatherFactory(OPENWEATHER_API_KEY);

  Weather? weather;
  TextEditingController locationController = TextEditingController();
  bool showCityInput = false; // Флаг для управления видимостью текстового поля

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  // Метод для получения текущего местоположения пользователя
  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Службы определения местоположения отключены.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Разрешение на доступ к местоположению отклонено');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Разрешение на доступ к местоположению отклонено навсегда');
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    Weather? currentWeather = await wf.currentWeatherByLocation(
        position.latitude, position.longitude);

    setState(() {
      weather = currentWeather;
    });
  }

  // Метод для получения погоды по названию города
  Future<void> _getWeatherByCityName() async {
    if (locationController.text.isNotEmpty) {
      try {
        Weather? currentWeather =
        await wf.currentWeatherByCityName(locationController.text);

        // Проверяем, получили ли мы данные
        if (currentWeather != null) {
          setState(() {
            weather = currentWeather;
            showCityInput = false; // Скрываем текстовое поле после поиска
          });
        } else {
          // В случае ошибки или пустого ответа
          print('Ошибка: Не удалось получить данные для города ${locationController.text}');
        }
      } catch (e) {
        // Отлавливаем ошибки
        print('Ошибка при получении данных погоды: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Weather App'),
      //   backgroundColor: Colors.white,
      //   foregroundColor: Colors.black,
      //   elevation: 0,
      // ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  // Текстовое поле отображается только если showCityInput == true
                  if (showCityInput)
                    Expanded(
                      child: TextField(
                        controller: locationController,
                        decoration: const InputDecoration(
                          hintText: 'Введите город',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (value) => _getWeatherByCityName(),
                      ),
                    ),
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      setState(() {
                        showCityInput = !showCityInput; // Переключаем видимость
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              weather == null
                  ? const Center(child: CircularProgressIndicator())
                  : _buildUI(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUI() {
    if (weather == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _locationHeader(),
        const SizedBox(height: 20),
        _dateTimeInfo(),
        const SizedBox(height: 20),
        _weatherIcon(),
        const SizedBox(height: 20),
        _currentTemp(),
        const SizedBox(height: 20),
        _extraInfo(),
      ],
    );
  }

  Widget _locationHeader() {
    return Text(
      weather?.areaName ?? '',
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _dateTimeInfo() {
    DateTime now = weather!.date!;
    return Column(
      children: [
        Text(
          DateFormat('h:mm a').format(now),
          style: const TextStyle(
            fontSize: 35,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              DateFormat("EEEE").format(now),
              style: const TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              " ${DateFormat("d.M.y").format(now)}",
              style: const TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _weatherIcon() {
    return Column(
      children: [
        Image.network(
          "http://openweathermap.org/img/wn/${weather?.weatherIcon}@4x.png",
          height: 150,
          errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.error, size: 50),
        ),
        Text(
          weather?.weatherDescription ?? "",
          style: const TextStyle(
            color: Colors.black,
            fontSize: 20,
          ),
        ),
      ],
    );
  }

  Widget _currentTemp() {
    return Text(
      "${weather?.temperature?.celsius?.toStringAsFixed(0)}° C",
      style: const TextStyle(
        color: Colors.black,
        fontSize: 90,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _extraInfo() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Max: ${weather?.tempMax?.celsius?.toStringAsFixed(0)}° C",
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                "Min: ${weather?.tempMin?.celsius?.toStringAsFixed(0)}° C",
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Wind: ${weather?.windSpeed?.toStringAsFixed(0)} m/s",
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                "Humidity: ${weather?.humidity?.toStringAsFixed(0)}%",
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
