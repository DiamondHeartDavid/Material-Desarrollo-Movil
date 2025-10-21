import 'package:flutter/material.dart';
class Rotacion extends StatelessWidget {
  const Rotacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Container")),
       body: Stack(
            children: [

               Positioned(
                top: 50,
                 left: 100,
                 child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.amber,
                 ),
               ),

               Positioned(
                top: 50,
                 left: 100,
                 child: Transform(
                   alignment: Alignment.center,
                   transform: Matrix4.rotationZ(0.3),
                   child: Container(
                    width: 200,
                    height: 200,
                    color: Colors.red,
                   ),
                 ),
               ),

                  Positioned(
                top: 50,
                 left: 100,
                 child: Transform(
                   alignment: Alignment.center,
                   transform: Matrix4.rotationZ(0.6),
                   child: Container(
                    width: 200,
                    height: 200,
                    color: Colors.green,
                    child: const Text("Hola mundo"),
                   ),
                 ),
               ),


            ]
       )
  );
  }
}