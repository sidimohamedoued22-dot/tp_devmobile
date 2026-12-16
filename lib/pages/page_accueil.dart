import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.search),
        actions: [

          IconButton(
            color: Colors.white,
            onPressed: (){
              //toutes les actions du button
              debugPrint("Navigation vers la page profif");
              Navigator.pushNamed(context, "/page-profil");
            }, 
            icon: Icon(Icons.person, color: Colors.white,),
            tooltip: "voir la page de profil",
            ),

            IconButton(
               onPressed: (){
              //toutes les actions du button
              debugPrint("Navigation vers la parametre");
              Navigator.pushNamed(context, "/page-parametre");
            } , 
              icon: Icon(Icons.settings, color: Colors.white,),
              tooltip: "Voir la page parametre", ),


            IconButton(
              tooltip: "Acceder à la Page compteur",
              onPressed: (){
              debugPrint("Navigation vers la page compteur");
              Navigator.pushNamed(context, '/page-compteur');
            }, icon: Icon(Icons.countertops),
            ),

        ],

        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: const Text("Accueil"),

      ),

      body: Center(
        child : SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: double.infinity,
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Bienvenue sur l'application ! "),
                Container(
                  width: 200,
                  height: 400,
                  color: Colors.blue,
                ),
                const Text("Cette application est fonctionnnelle! "),
                Container(
                  width: 200,
                  height: 800,
                  margin: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    color: Colors.green.shade900,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),
        )

      ),
    );
  }
}