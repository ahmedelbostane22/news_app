import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/Core/constans/routes/app_router.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';
import 'package:news_app/Core/constans/themes/app_constans.dart';
import 'package:news_app/Core/constans/themes/main_theme.dart';
import 'package:news_app/features/home/home_services/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/pages/home_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeCubit()),
    
      ],
      child: const MyApp(),
    ),
  );
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(AppConstants.localData); 

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final isDarkmod = false;
    return MaterialApp(
      title: AppConstants.appName,

      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkmod ? ThemeMode.dark : ThemeMode.light,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRoutes.home,
      debugShowCheckedModeBanner: false ,
      
      home: HomePage(
        
      ),
    );
  }
}


