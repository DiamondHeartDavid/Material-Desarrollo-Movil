import 'package:flutter/material.dart';
class Compra extends StatefulWidget {
  const Compra({super.key});

  @override
  State<Compra> createState() => _CompraState();
}

class _CompraState extends State<Compra> {
  int total=0;
  TextEditingController cntCantidad = TextEditingController();
  TextEditingController cntPrecio   = TextEditingController();
  void calcularTotal(){
    setState(() {
       int cantidad = int.parse(cntCantidad.text);
       int precio   = int.parse(cntPrecio.text);
       total        = cantidad * precio;
    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       appBar: AppBar(title: const Text("Total compra")),
       body: Center(
         child: Column(
            children:  [

                    TextField(
                    controller: cntCantidad,
                    decoration: const InputDecoration(
                      labelText: "Digite cantidad",
                      border: OutlineInputBorder()
                    ),
                 ),

                    TextField(
                      keyboardType: TextInputType.number,
                    controller: cntPrecio,
                    decoration: const InputDecoration(
                      hintText: "Digite precio",
                      border: OutlineInputBorder()
                    ),
                 ),

                 ElevatedButton(onPressed: (){
                      calcularTotal();
                 }, child: const Text("Calcular")),

                 Text("$total", style: const TextStyle(fontSize: 30),)

            ],
         ),
       ),
    );
  }
}

