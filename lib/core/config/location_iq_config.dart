import 'package:flutter_dotenv/flutter_dotenv.dart';

class LocationIqConfig {
  static String get apiKey => dotenv.env['LOCATIONIQ_API_KEY'] ?? '';
}
