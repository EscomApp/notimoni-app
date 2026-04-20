import 'package:flutter/material.dart';
import 'package:notimoni/core/theme/app_colors.dart';

class AsymmetricCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    final width = size.width;
    final height = size.height;
    

    path.moveTo(0, 0);              
    path.lineTo(width, 0);  

    path.lineTo(width, height);


    // path.lineTo(width-30, height-30);
 


// courbure du bas a droite vers le haut 
    path.cubicTo(
      width-20, height-40, //debut de courbe
      width-50, height-60, //fin de courbe
      width-80, height-60 // point ou on arrive
    );

    path.lineTo(90, height-60);

//  courbure du bas gauche vers le haut 
    path.cubicTo(
      0, height-60, //debut de courbe
      0, height-120, //fin de courbe
      0, height-120 // point ou on arrive
    );


    // path.lineTo(0, height-60); 
  

      path.close();

      return path;
 
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class FancyCard extends StatelessWidget {
  const FancyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: AsymmetricCardClipper(),
      child: Container(
        height: 270,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
             AppColors.action,
            AppColors.action.withValues(alpha: 0.5),
             
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.all(20),
        // child: Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Text(
        //       "Total Spend",
        //       style: TextStyle(color: Colors.white70),
        //     ),
        //     SizedBox(height: 8),
        //     Text(
        //       "\$145.00",
        //       style: TextStyle(
        //         color: Colors.white,
        //         fontSize: 24,
        //         fontWeight: FontWeight.bold,
        //       ),
        //     ),
        //   ],
        // ),
      ),
    );
  }
}