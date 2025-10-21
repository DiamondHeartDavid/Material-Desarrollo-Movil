import 'package:flutter/material.dart';
import 'tendencias.dart';

class principal extends StatelessWidget {
  const principal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Principal")),
       body: Center(
         child: Column(
            children:  [    

                 ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, '/pantallaFila');
                 }, child: const Text("Ej Filas")),          

                 ElevatedButton(onPressed: (){
                      Navigator.pushNamed(context, '/pantallaTopicos');
                 }, child: const Text("Ej Topicos")),

                  ElevatedButton(onPressed: (){
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => const Tendencias())
                     );
                 }, child: const Text("Otra Pantalla")),
            ],
         ),
       ),
    );
  }
}