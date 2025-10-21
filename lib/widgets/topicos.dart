import 'package:flutter/material.dart';

class pantallaTopicos extends StatelessWidget {
  const pantallaTopicos({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       appBar: AppBar(title: const Text("Container")),
       body: 
       
        SizedBox (
          height: 150,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
                topicos("Java", "30 post", Colors.amber),
                topicos("C++", "10 post", Colors.green.shade100),
                topicos("JS" ,"10 post", Colors.red.shade100),
                topicos("DART", "1 post", Colors.blue.shade100),
                topicos("PYHTON", "10 post", Colors.green.shade100),
                topicos("PYHTON", "10 post", Colors.green.shade100),
            ],
          ),
        )       
    );
  }

  Widget topicos(String titulo, String subtitulo, Color c){
      return Container(
              
               width:  150,
               height: 150,                            // MediaQuery.of(context).size.height
               margin: const EdgeInsets.all(5),
               padding: const EdgeInsets.all(10),

               decoration:  BoxDecoration(
                  color: c,
                  borderRadius: const BorderRadius.all(Radius.circular(10))
               ),

               child: Column(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children:   [
                     Text(titulo, style: const TextStyle(fontSize: 28),),
                     Text(subtitulo, style:const TextStyle(fontSize: 18),),
                    //  Text("40 Post", style: TextStyle(fontSize: 22),),
                 ],
               )       
      );
  }
}