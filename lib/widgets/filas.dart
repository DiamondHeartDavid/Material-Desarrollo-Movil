import "package:flutter/material.dart";

class fila extends StatelessWidget {
  const fila({super.key});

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

           child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center ,
              children: const [
                   Text("Hola 1", style: TextStyle(fontSize: 20),),
                   Text("Hola 2", style: TextStyle(fontSize: 20),),
               

              ],
           )       
       )       
    );
  }
}