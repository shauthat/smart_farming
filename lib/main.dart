import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:smart_farming/constants.dart';
import 'package:smart_farming/main_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Intl.defaultLocale = kAppLocale;
  initializeDateFormatting(kAppLocale);
  const storage = FlutterSecureStorage();

  String? token = await storage.read(key: 'token');

  runApp(SmartFarmingApp(
    token: token,
  ));
}
