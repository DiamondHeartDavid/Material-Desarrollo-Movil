import "package:flutter/material.dart";



class Diseno1 extends StatelessWidget {
  const Diseno1({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

       body: Stack(
        
        children: [

            Positioned(
              top: 100,
              child: SizedBox(
                height: MediaQuery.of(context).size.height*0.6,
                
                child: CustomPaint(
                    size: Size(
                      MediaQuery.of(context).size.width ,
                      MediaQuery.of(context).size.height),
                      painter: figura(),
                ))
              
            ),

            Positioned(
              top: 250,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                
                child: Center(child: Text("Hola"))
              )
            )

        ]
        
        
        ),
    );
  }
}

class figura extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
      var paint  = Paint()
      ..color = Colors.red
      ..strokeWidth  =15
      // ..style =PaintingStyle.stroke
      ;


      var path = Path();

      path.moveTo(size.width*0.5, 0);
      path.lineTo(0, size.height*0.5);
      
      // path.lineTo(size.width*0.5, size.height);

      path.quadraticBezierTo(size.width*0.5, size.height*0.5, size.width*0.5, size.height);
      // path.lineTo(size.width, size.height*0.5);
      path.quadraticBezierTo(size.width*0.5, size.height*0.5, size.width, size.height*0.5);

      path.lineTo(size.width*0.5, 0);

      canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
     return true;
  }
  
}