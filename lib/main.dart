import 'package:flutter/material.dart';
import 'widgets/topicos.dart';
import 'widgets/filas.dart';
import 'widgets/Diseno1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'app CUC',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        // useMaterial3: true
      ),
      // home: const pantallaTopicos(),
      initialRoute: '/',
      routes: {
         '/':(context) => const Diseno1(),
         '/pantallaFila':(context) => const fila(),
         '/pantallaTopicos':(context) => const pantallaTopicos(),
      },
    );
  }
}


class Alerta extends StatelessWidget {
  const Alerta({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Container")),
        body: Center(
            child: 
            ElevatedButton(
              onPressed: () {
                  notificacion(context);
              },
              child:  const Text("Mostrar Alerta"),)
        ),
    );
  }
  
  notificacion(BuildContext context){

    Widget botonOk  =  TextButton(onPressed: (){}, child: const Text("Aceptar"));
    // ignore: unused_local_variable
    Widget botonCa  =  TextButton(onPressed: (){}, child: const Text("Cancelar"));

    AlertDialog al = AlertDialog(
        title: const Text("Holaaa"),
        content: const Text("Hola Mundo"),
        actions: [
           botonOk
        ],
    );

    showDialog(
      context: context, 
      builder: (BuildContext context){
          return al;
      });
  }
}


class wStack extends StatelessWidget {
  const wStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Container")),
       body: Stack(
            children: [

               Positioned(
                 left: 10,
                 child: Container(
                  width: 300,
                  height: 300,
                  color: Colors.amber,
                 ),
               ),

               Positioned(
                top: 400,
                 child: Container(
                  width: 200,
                  height: 200,
                  color: Colors.red,
                 ),
               ),

               Positioned(
                 top: 40,
                 left: 100,
                 child: Container(
                  width: 150,
                  height: 150,
                  color: Colors.purple,
                 ),
               ),

            ],)
       
      );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("App CUC"), centerTitle: true,),
        body: Center(
          child: ElevatedButton(
              onPressed: () {
                print("Hola");
              },
              child: const Text("Hola", style: TextStyle(color: Colors.pink, fontSize: 25)),
              onLongPress: (){
                print("Hola ..................");
              },
              ),
        )
      );
  }
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int cnt = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(title: const Text("Contador")),
       body: Center(
         child: Column(
            children: [

                 Text("$cnt", style: const TextStyle(fontSize: 30),), 

                 ElevatedButton(
                  onPressed: () {
                     
                     setState(() {
                       cnt++;
                     });
                    
                  }, child: const Text("Aumentar")),

                  const Text("hola")

            ],
         ),
       ),
    );
  }
}
