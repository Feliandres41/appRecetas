import 'package:app_recetas/providers/provider_recipes.dart';
import 'package:app_recetas/widgets/home_widget.dart';
import 'package:app_recetas/widgets/search_widget.dart';
import 'package:app_recetas/widgets/splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(getProviders());
}

class getProviders extends StatelessWidget{
  const getProviders({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>ProviderRecipes())
    ],child: Myapp(),
    );
  }
}

class Myapp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/':(context)=>SplashWidget(),
        '/home':(context)=>HomeWidget(),
        '/search':(context)=>SearchWidget()
      },
      theme: ThemeData.dark().copyWith(
        appBarTheme: AppBarThemeData(
          backgroundColor: const Color.fromARGB(255, 236, 30, 15)
        )
      ),
    );
  }
}