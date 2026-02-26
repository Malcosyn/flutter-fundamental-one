import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:resto_app/data/ApiService.dart';
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:resto_app/data/model/RestaurantSearchModel.dart' as searchModel;
import 'package:resto_app/navigation/NavigationRoute.dart';
import 'package:resto_app/provider/AddCustomerReviewProvider.dart';
import 'package:resto_app/provider/RestaurantAllListProvider.dart';
import 'package:http/http.dart' as http;
import 'package:resto_app/provider/RestaurantSearchProvider.dart';
import 'package:resto_app/provider/ThemeProvider.dart';
import 'package:resto_app/ui/HomePage.dart';
import 'package:resto_app/ui/RestaurantDetail.dart';
import 'package:resto_app/ui/RestaurantSearchDetail.dart';
import 'package:resto_app/ui/SearchPage.dart';
import 'package:resto_app/ui/SettingPage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeProvider = await ThemeProvider.create();
  runApp(MyApp(themeProvider: themeProvider));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.themeProvider});

  final ThemeProvider themeProvider;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              RestaurantAllListProvider(apiService: ApiService(http.Client())),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              RestaurantSearchProvider(apiService: ApiService(http.Client())),
        ),
        ChangeNotifierProvider(
            create: (_) => AddCustomerReviewProvider(apiService: ApiService(http.Client()))
        ),
        ChangeNotifierProvider.value(
          value: themeProvider,
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Flutter Demo',
            initialRoute: NavigationRoute.HomeRoute.name,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0F4C5C),
                brightness: Brightness.light,
              ),
              useMaterial3: true,
              textTheme: GoogleFonts.merriweatherTextTheme(),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF0F4C5C),
                foregroundColor: Colors.white,
              ),
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF0F4C5C),
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
              textTheme: GoogleFonts.merriweatherTextTheme(
                ThemeData.dark().textTheme,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: Color(0xFF0F4C5C),
                foregroundColor: Colors.white,
              ),
            ),
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            routes: {
              NavigationRoute.HomeRoute.name: (context) => const HomePage(),
              NavigationRoute.DetailRestRoute.name: (context) => RestaurantDetail(
                  restaurant: ModalRoute.of(context)?.settings.arguments as Restaurant,
              ),
              NavigationRoute.SearchRestrRoute.name: (context) => const SearchPage(),
              NavigationRoute.SearchDetailRestRoute.name: (context) => RestaurantSearchDetail(
                  restaurant: ModalRoute.of(context)?.settings.arguments as searchModel.Restaurant
              ),
              NavigationRoute.SettingRoute.name: (context) => const SettingPage(),
            },
          );
        },
      ),
    );
  }
}
