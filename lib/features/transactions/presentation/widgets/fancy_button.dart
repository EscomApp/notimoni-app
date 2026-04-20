import 'package:flutter/material.dart';
import 'package:notimoni/core/theme/app_colors.dart';

class FancyBottomBar extends StatelessWidget {
   final List<BottomBarItem> items; // 0, 2 ou 4 max
    final FabConfig fab;

    const FancyBottomBar({
      super.key,
      required this.items,
      required this.fab,
    });


  @override
  Widget build(BuildContext context) {
     final leftItems = <BottomBarItem>[];
    final rightItems = <BottomBarItem>[];

    // 👉 placement automatique 1-1 ou 2-2
    if (items.length == 2) {
      leftItems.add(items[0]);
      rightItems.add(items[1]);
    } else if (items.length == 4) {
      leftItems.addAll([items[0], items[1]]);
      rightItems.addAll([items[2], items[3]]);
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final fabSize = width * 0.16;
        final barHeight = fabSize * 1.4; // 🔥 plus d’espace

        return SizedBox(
          height: barHeight + fabSize, // 🔥 IMPORTANT (évite la coupure)
          child: Stack(
            clipBehavior: Clip.none, // 🔥 LA CLÉ
            alignment: Alignment.bottomCenter,
            children: [
               
              Positioned(
                bottom: 0,
                child: ClipPath(
                  clipper: 
                  NotchedBottomBarClipper()
                  ,
                  child: Container(
                    height: barHeight,
                    width: width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 20,
                          offset: Offset(0, -6),
                        )
                      ],
                    ),
                  ),
                ),
              ),

               // 🔵 LEFT ITEMS
                  Positioned(
                    bottom:30,
                    left: 0,
                    right: MediaQuery.of(context).size.width / 2 + 40,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: leftItems
                          .map(
                            (item) => GestureDetector(
                              onTap: item.onTap,
                              child: item.icon,
                            ),
                          )
                          .toList(),
                    ),
                  ),

                  // 🔵 RIGHT ITEMS
                  Positioned(
                    bottom:30,
                    left: MediaQuery.of(context).size.width / 2 + 40,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: rightItems
                          .map(
                            (item) => GestureDetector(
                              onTap: item.onTap,
                              child: item.icon,
                            ),
                          )
                          .toList(),
                    ),
                  ),
              // ✅ BARRE (CLIPPÉE MAIS PAS LE RESTE)

              // ✅ BOUTON FLOTTANT (NON CLIPPÉ)
              Positioned(
                bottom: barHeight - (fabSize / 2),
                child: Container(
                  width: fabSize,
                  height: fabSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        AppColors.action,
                        AppColors.action.withValues(alpha: 0.5),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    // boxShadow: [
                    //   // 🔥 OMBRE PRINCIPALE
                    //   BoxShadow(
                    //     color: Colors.deepPurple.withOpacity(0.4),
                    //     blurRadius: 25,
                    //     spreadRadius: 3,
                    //     offset: Offset(0, 10),
                    //   ),

                    //   // 🔥 LUMIÈRE (effet premium)
                    //   BoxShadow(
                    //     color: Colors.white.withOpacity(0.6),
                    //     blurRadius: 10,
                    //     offset: Offset(-2, -2),
                    //   ),
                    // ],
                  ),
                  child: Center(child: fab.icon),
                  // Icon(
                  //   Icons.add,
                  //   color: Colors.white,
                  //   size: fabSize * 0.45,
                  // ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


class NotchedBottomBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    final width = size.width;
    final height = size.height;

    final centerX = width / 2;

    // 🔥 Responsive + calibré pixel perfect
    final notchRadius = width * 0.085;
    final curveDepth = notchRadius * 1.25;
    final sideCurve = notchRadius * 0.9;

    path.moveTo(0, 0);

    // gauche
    path.lineTo(centerX - notchRadius - sideCurve, 0);

    // courbe entrée (super smooth)
    path.cubicTo(
      centerX - notchRadius,
      0,
      centerX - notchRadius,
      curveDepth,
      centerX,
      curveDepth,
    );

    // courbe sortie
    path.cubicTo(
      centerX + notchRadius,
      curveDepth,
      centerX + notchRadius,
      0,
      centerX + notchRadius + sideCurve,
      0,
    );

    // droite
    path.lineTo(width, 0);

    // bas
    path.lineTo(width, height);
    path.lineTo(0, height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class BottomBarItem {
  final Widget icon; // Icon ou Image
  final VoidCallback onTap;

  BottomBarItem({
    required this.icon,
    required this.onTap,
  });
}

class FabConfig {
  final Widget icon; // Icon ou Image
  final VoidCallback onTap;

  FabConfig({
    required this.icon,
    required this.onTap,
  });
}