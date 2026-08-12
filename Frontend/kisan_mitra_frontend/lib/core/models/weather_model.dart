class WeatherForecast {
  final String day;
  final String temp;
  final String iconCode;
  final bool isAlert;
  
  WeatherForecast({required this.day, required this.temp, required this.iconCode, this.isAlert = false});
}

class WeatherModel {
  final String location;
  final String temp;
  final String description;
  final String humidity;
  final String wind;
  final String visibility;
  final String summaryTitle;
  final String summaryDesc;
  final String alertMsg;
  final List<WeatherForecast> forecast;

  WeatherModel({
    required this.location,
    required this.temp,
    required this.description,
    required this.humidity,
    required this.wind,
    required this.visibility,
    required this.summaryTitle,
    required this.summaryDesc,
    required this.alertMsg,
    required this.forecast,
  });
}
