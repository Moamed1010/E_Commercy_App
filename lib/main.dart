import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/routing/router_generator.dart';
import 'package:e_commercy/core/styles/app_thems.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
    await setupServiceLocator();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ScreenUtilInit(
      designSize: const Size(390, 844),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'E_Commercy App',
        theme: AppThemes.lightTheme,
        routerConfig: RouterGenerator.goRouter,
          
        ),
      
    );
  }
}
