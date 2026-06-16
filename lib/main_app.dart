import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_farming/blocs/auth/auth_bloc.dart';
import 'package:smart_farming/blocs/dashboard/dashboard_bloc.dart';
import 'package:smart_farming/blocs/log/log_bloc.dart';
import 'package:smart_farming/blocs/plant/plant_bloc.dart';
import 'package:smart_farming/blocs/profile/profile_bloc.dart';
import 'package:smart_farming/blocs/soil_moisture/soil_moisture_bloc.dart';
import 'package:smart_farming/ui/app/main_page.dart';
import 'package:smart_farming/ui/auth/login_page.dart';

class SmartFarmingApp extends StatelessWidget {
  final String? token;
  const SmartFarmingApp({super.key, this.token});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthBloc(),
        ),
        BlocProvider(
          create: (context) => DashboardBloc(),
        ),
        BlocProvider(
          create: (context) => PlantBloc(),
        ),
        BlocProvider(
          create: (context) => SoilMoistureBloc(),
        ),
        BlocProvider(
          create: (context) => LogBloc(),
        ),
        BlocProvider(
          create: (context) => ProfileBloc(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Builder(
          builder: (context) {
            if (token != null) {
              return const MainPage();
            } else {
              return const LoginPage();
            }
          },
        ),
      ),
    );
  }
}
