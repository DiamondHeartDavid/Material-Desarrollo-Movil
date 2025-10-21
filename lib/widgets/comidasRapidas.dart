import 'package:flutter/material.dart';

const comidas = [
       {"nombre":"pizza", "precio": 1200, "imagen": "pizza.png", "color": Colors.green},
       {"nombre":"Burger", "precio": 2200, "imagen": "burger.png", "color": Colors.pink},
       {"nombre":"Hotdog", "precio": 200, "imagen": "hotdog.png", "color": Colors.cyan},
  ];





class comidasRapidas extends StatelessWidget {
  const comidasRapidas({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Container")),
       body: 
           GestureDetector(
            onTap: () {
               print("cargar otra vista ");
            },
             child: Container(
                 width: MediaQuery.of(context).size.width,
                 height: 190,
                 margin: const EdgeInsets.all(10),
                 padding: const EdgeInsets.all(10),
           
                 child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: 
                         comidas.map((e) => cmd(e["nombre"].toString(), e["imagen"].toString(), 
                                e["precio"].toString(), e["color"] as Color)).toList()
                 
                 ),
             ),
           )
       );
  }

  Widget cmd(String nombre, String img , String precio, Color c){
    return Container(
              
               width:  150,
              //  height: 150,                            // MediaQuery.of(context).size.height
               margin: const EdgeInsets.all(5),
               padding: const EdgeInsets.all(10),

               decoration:  BoxDecoration(
                  color: c,
                  borderRadius: const BorderRadius.all(Radius.circular(10))
               ),

               child: Column(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //  crossAxisAlignment: CrossAxisAlignment.start,
                 children:   [
                     Image.asset("assets/images/$img", width: 80,) 
                     , 
                     Text(nombre  , style:const TextStyle(fontSize: 22),)
                     ,
                     Text("\$$precio"  , style:const TextStyle(fontSize: 16),)
                    //  Text("40 Post", style: TextStyle(fontSize: 22),),
                 ],
               )       
      );
  }
}