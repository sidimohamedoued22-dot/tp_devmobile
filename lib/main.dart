import 'package:flutter/material.dart';
import 'package:tp_devmobile/pages/page_404.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_compteur.dart';
import 'package:tp_devmobile/pages/page_parametre.dart';
import 'package:tp_devmobile/pages/page_profil.dart';

void main(){
  runApp(const MonApplicationDeTest());

}

class MonApplicationDeTest extends StatelessWidget {
  const MonApplicationDeTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "INGC2 - TP DevMobile",
      home: PageAccueil(),
      onUnknownRoute: (settings){
        return MaterialPageRoute(builder: (context)=> Page404());
      },
      routes: {
        '/Oulimata' : (context) =>PageAccueil(),
        '/page-profil' : (context) => PageProfil(),
        '/page-parametre' : (context) => PageParametre(),
        '/page-compteur' : (context)  => PageCompteur(),
      },
    );
  }
}