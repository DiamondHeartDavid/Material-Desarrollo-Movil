import 'package:flutter/material.dart';
class ListaDesplegable extends StatefulWidget {
  const ListaDesplegable({super.key});

  @override
  State<ListaDesplegable> createState() => _ListaDesplegableState();
}

class _ListaDesplegableState extends State<ListaDesplegable> {

  List<String> opciones = ["opcion 1", "opcion 2", "opcion 3"];

  Map<String, String>  opc = {
    "1":"opcion 1",
    "2":"opcion 2",
    "3":"opcion 3",
  };
  
  String?  seleccionada = "1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("DropDownButton")),
       body: Center(
        child:
           // DropdownButtonFormField 
            DropdownButton<String>(
                 value: seleccionada,
                 onChanged: (String? value) {
                   setState(() {
                      seleccionada = value;
                   },);
                
                 },
                 items: opc.entries.map((e){
                       return DropdownMenuItem<String>(
                          value: e.key,
                          child: Text(e.value),

                       );}
                 ).toList(),
            )
        ),
    );
  }
}
