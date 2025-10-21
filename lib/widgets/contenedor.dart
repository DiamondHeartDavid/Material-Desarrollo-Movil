import 'package:flutter/material.dart';
class Contenedor extends StatelessWidget {
  const Contenedor({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       appBar: AppBar(title: const Text("Container")),
       body: Container(
          
           width:  MediaQuery.of(context).size.width,
           height: 100,                            // MediaQuery.of(context).size.height
           margin: const EdgeInsets.all(10),
           padding: const EdgeInsets.all(10),

           decoration: const BoxDecoration(
              color: Colors.amber,
              borderRadius: BorderRadius.all(Radius.circular(10))
           ),

           child: const Text("Hola Mundo", style: TextStyle(fontSize: 28),),
       
       )       
    );
  }
}