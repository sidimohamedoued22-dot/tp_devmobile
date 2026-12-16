import 'package:flutter/material.dart';

class Page404 extends StatelessWidget {
  const Page404({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 106, 2, 2),
        foregroundColor: Colors.white,
        title: const Text("Page 404"),
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.red.shade900,
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 12,
            children: [
              Text("Page non trouvée", style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),),
              TextButton(onPressed: (){
                Navigator.pushNamedAndRemoveUntil(context, '/Oulimata', (predicate)=>false);

              }, child: Text("Retourner à l'accueil")),
            ],
          ),
        ),
      ),
    );
  }
}