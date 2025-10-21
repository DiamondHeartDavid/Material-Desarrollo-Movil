import 'package:flutter/material.dart';

class restaurante extends StatelessWidget {
  const restaurante({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Stack(
            children: [

               Positioned(
                 top: 0,
                 child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height*0.70,
                  color: Colors.green,
                 ),
               ),

               Positioned(
                 top: 100,
                 child: SizedBox(
                    width:  MediaQuery.of(context).size.width,
                    child: const Center(
                      child:  Text("¿Tienes Hambre ?",
                        style: TextStyle(fontSize: 32),),
                    ),
                 )
               ),

              Positioned(
                 top: 120,
                 child: SizedBox(
                    width:  MediaQuery.of(context).size.width,
                    child: Image.asset("assets/images/fondo.png")
                 )
               ),

               Positioned(
                 top: 450,
                 child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 210 ,
                  // color: Colors.red,
                  // margin:  const EdgeInsets.only(left: 5),
                  child: const menu(),
                 
                 ),
               ),
              
                

            ],)
       
      );
  }
}

const comidas = [
       {"nombre":"pizza", "precio": 1200, "imagen": "pizza.png", "color": Colors.green},
       {"nombre":"Burger", "precio": 2200, "imagen": "burger.png", "color": Colors.pink},
       {"nombre":"Hotdog", "precio": 200, "imagen": "hotdog.png", "color": Colors.cyan},
  ];


class menu extends StatelessWidget {
  const menu({super.key});

  

  @override
  Widget build(BuildContext context) {
    return 
      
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
           );
       
  }

  Widget cmd(String nombre, String img , String precio, Color c){
    return Container(
              
               width:  150,
              //  height: 150,                            // MediaQuery.of(context).size.height
               margin: const EdgeInsets.all(5),
               padding: const EdgeInsets.all(10),

               decoration:   BoxDecoration(
                  color: Colors.white,
                  borderRadius:  BorderRadius.circular(10),
                  border: Border.all(color: Colors.black, width: 2)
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