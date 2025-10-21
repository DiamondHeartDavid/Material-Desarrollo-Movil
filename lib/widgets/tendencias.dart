import 'package:flutter/material.dart';

class Tendencias extends StatelessWidget {
  const Tendencias({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Tendencias")),
       body: ListView(
         children: [
 


              autorTen(context, "Java es un lenguaje de programación y una plataforma" 
                  "informática que fue comercializada "
                  "informática que fue comercializada "
                  "informática que fue comercializada "
                  "informática que fue comercializada "
                    "por primera vez en 1995 por Sun Microsystems", Colors.red.shade100),


              autorTen(context, "Java es un lenguaje de programación y una plataforma" 
                  "informática que fue comercializada "
                    "por primera vez en 1995 por Sun Microsystems", Colors.green.shade100),

 
         ],
       )
       
      );
  }

  Widget autorTen(BuildContext context, String Texto, Color c){
    return Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.all(10),
          // height: 171,
          constraints:  const BoxConstraints(minHeight: 120),
          decoration:  BoxDecoration(
             borderRadius: const BorderRadius.all(Radius.circular(10)),
             color: c
          ),
          child: Column(
              //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [

                  Row(
                     children: [
                        Container(
                          margin: const EdgeInsets.only(right: 10),
                          child: Image.asset("assets/images/avatar.png", width: 50,),
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                             Text("Juan Perez", style: TextStyle(fontSize: 20),),
                             Text("Visto Hace 3 segundos"),
                          ],
                        )
                     ], 
                   ),
                   const SizedBox(height: 10,)
                  ,
                   Text(Texto, 
                    textAlign: TextAlign.justify,)
                  ,

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                        Expanded(
                          child: Container(
                            color: Colors.grey,
                            child: Row(
                              children: [
                                IconButton(onPressed: (){
                                  print("Hola");
                                }, 
                                icon: const Icon(Icons.thumb_up))
                                ,
                                const Text("120 Likes")
                              ],
                            ),
                          ),
                        )
                        ,
                         Expanded(
                           child: Container(
                            color: Colors.amber,
                             child: Row(
                              children: [
                                IconButton(onPressed: (){}, 
                                icon: const Icon(Icons.remove_red_eye_sharp, color: Colors.white,))
                                ,
                                const Text("20 vistas")
                              ],
                                                 ),
                           ),
                         )

                    ],
                  )  
               ],
          ) ,
       );
  }
}