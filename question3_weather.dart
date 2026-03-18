import 'dart:async';
import 'dart:math';

Future<Map<String, dynamic>> fetchWeatherData(String city) async {
  print('Fetching weather for $city...');
  
  await Future.delayed(Duration(seconds: 2));
  
  final random = Random();
  int temperature = 15 + random.nextInt(21);
  
  final conditions = ['Sunny', 'Rainy', 'Cloudy'];
  String condition = conditions[random.nextInt(conditions.length)];
  
  return {
    'city': city,
    'temperature': temperature,
    'condition': condition,
    'timestamp': DateTime.now().toString(),
  };
}

Future<List<Map<String, dynamic>>> fetchMultipleCities(
    List<String> cities) async {
  print('\nFetching weather for ${cities.length} cities concurrently...');
  
  List<Future<Map<String, dynamic>>> futures = cities
      .map((city) => fetchWeatherData(city))
      .toList();
  
  return await Future.wait(futures);
}

Stream<String> weatherUpdates(String city) async* {
  print('\n🌊 Starting weather stream for $city...');
  
  final random = Random();
  
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(seconds: 2));
    
    int temperature = 15 + random.nextInt(21);
    String time = DateTime.now().toString().split('.')[0];
    
    yield 'City: $city, Temp: ${temperature}°C, Time: $time (Update $i/5)';
  }
  
  print('✓ Weather stream for $city closed');
}

void main() async {
  print('=' * 60);
  print('Question 3: The Weather Data Fetcher');
  print('=' * 60);
  
  try {
    List<String> cities = ['New York', 'London', 'Tokyo'];
    
    print('\n--- Concurrent Weather Fetch ---');
    List<Map<String, dynamic>> weatherData =
        await fetchMultipleCities(cities);
    
    print('\n--- Weather Data Results ---');
    for (var data in weatherData) {
      print(
          '📍 ${data['city']}: ${data['temperature']}°C, ${data['condition']}');
      print('   Time: ${data['timestamp']}\n');
    }
    
    print('\n--- Weather Stream for Paris ---');
    await for (String update in weatherUpdates('Paris')) {
      print('  📊 $update');
    }
    
    print('\n' + '=' * 60);
    print('All operations completed successfully!');
    print('=' * 60);
  } catch (e) {
    print('Error occurred: $e');
  }
}
