import 'package:e_commercy/core/routing/router_generator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_commercy/core/dependencyinjection/service_locator.dart';
import 'package:e_commercy/core/storage_helper/storage_helper.dart';
import 'package:e_commercy/core/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  final token = await sl<StorageHelper>().getToken();

  String startRoute = (token != null && token.isNotEmpty)
      ? AppRouter.mainScreen
      : AppRouter.loginScreen;

  runApp(MyApp(startRoute: startRoute));
}

class MyApp extends StatelessWidget {
  final String startRoute;

  const MyApp({super.key, required this.startRoute});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          theme: ThemeData.light(),
          debugShowCheckedModeBanner: false,
          title: 'E-Commerce App',

          routerConfig: RouterGenerator.createRouter(startRoute),
        );
      },
    );
  }
}
