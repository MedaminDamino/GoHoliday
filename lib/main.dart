import 'package:flutter/material.dart';
import 'package:projetclasse/pages/authentification.pages.dart';
import 'package:projetclasse/pages/contact.pages.dart';
import 'package:projetclasse/pages/gallerie.pages.dart';
import 'package:projetclasse/pages/home.pages.dart';
import 'package:projetclasse/pages/inscription.pages.dart';
import 'package:projetclasse/pages/meteo.pages.dart';
import 'package:projetclasse/pages/parametres.pages.dart';
import 'package:projetclasse/pages/pays.page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  final routes = {
    '/inscription': (context) => InscriptionPage(),
    '/authentification': (context) => AuthentificationPage(),
    '/home': (context) => HomePage()
  };
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/authentification': (context) => AuthentificationPage(),
        '/inscription': (context) => InscriptionPage(),
        '/home': (context) => HomePage(),
        '/meteo': (context) => MeteoPage(),
        '/gallerie': (context) => GaleriePage(),
        '/pays': (context) => PaysPage(),
        '/parameters': (context) => ParametersPage(),
        '/contact': (context) => ContactPage(),

      },
      debugShowCheckedModeBanner: false,
      home: FutureBuilder(
        future: SharedPreferences.getInstance(),
        builder: (context, snapshot) {
          bool b=snapshot.data?.getBool("connecter") ?? false;
          if(b) {
            print("SHOWING HOME PAGE - User is connected");
            return HomePage();
          } else {
            print("SHOWING AUTH PAGE - User NOT connected");
            return AuthentificationPage();
          }
        },

      ),
    );
  }
}
