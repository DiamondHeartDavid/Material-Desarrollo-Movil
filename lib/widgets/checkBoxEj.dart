import 'package:flutter/material.dart';
import '../customTextField.dart';


class ejCheck extends StatefulWidget {
  const ejCheck({super.key});

  @override
  State<ejCheck> createState() => _ejCheckState();
}

class _ejCheckState extends State<ejCheck> {
  bool estado = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  const Text("CheckBox"),),
      body: Column(
        children:  [

            // SizedBox(
            //   width: MediaQuery.of(context).size.width,
            //   child: CheckboxListTile(
            //     title:  const Text("¿Aceptar?"),
            //     value: estado, 
            //     onChanged: ((value) {
            //         setState(() {
            //           estado  = !estado;
            //         });
            //     })
            //   ),
            // ), 

            SizedBox(
              width: MediaQuery.of(context).size.width,
              child: const CustomTextField(placeHolder: "Digite nombre")),

             SizedBox(
              width: MediaQuery.of(context).size.width,
              child: const CustomTextField(placeHolder: "Digite password",isPassword:true)),

              const CustomTextField(placeHolder: "---",typeKeyB: TextInputType.number,)

            //  Text("¿Aceptar los terminos y ....?"),      
            //  Text("¿Aceptar los terminos y ....?"),      
            //  Text("¿Aceptar los terminos y ....?"),      
            //  Text("¿Aceptar los terminos y ....?"),      
            //  Text("¿Aceptar los terminos y ....?"),      
        ]
      ),
    );
  }
}
