import 'package:flutter/material.dart';
class ejRadio extends StatefulWidget {
  const ejRadio({super.key});

  @override
  State<ejRadio> createState() => _ejRadioState();
}

class _ejRadioState extends State<ejRadio> {
 String genero = "Masculino";
 
 @override
  Widget build(BuildContext context) {
    return  Scaffold(
       appBar: AppBar(title: const Text("radios")),
       body: Column(
            children: [
              const Text("Seleccione"),

              RadioListTile(
                  title: const Text("Masculino"),
                  value: "Masculino", 
                  groupValue: genero, 
                  onChanged: ((value) {
                     setState(() {
                        genero = value.toString();
                     });
                  })
              ),

              RadioListTile(
                title: const Text("Femenino"),
                  value: "Femenino", 
                  groupValue: genero, 
                  onChanged: ((value) {
                      setState(() {
                        genero = value.toString();
                      });
                  })
              ), 

              ElevatedButton(onPressed: (){
                  print(genero);
              }, child: const Text("enviar"))
            ],
        )
       );
  }
}


