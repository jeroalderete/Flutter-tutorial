import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title, this.nextPage});

  final String title;
  // asignamos nullable por que no pusimos required
  final Widget? nextPage;

  @override
  Widget build(BuildContext context) {
    // utilizamos Stack para poder poner un texto
    return GestureDetector(
      onTap: nextPage != null
          ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return nextPage!;
                  },
                ),
              );
            }
          : null,
      child: Stack(
        // alineamos el texto al centro
        alignment: Alignment.center,
        // children para multiples widgets
        children: [
          Hero(
            tag: "Hero 1",
            // agregamos cliprect para aplicar bordes
            child: AspectRatio(
              aspectRatio: 1920 / 1080,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.0),
                child: Image.asset(
                  'assets/images/1.jpg',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  color: Colors.teal,
                  colorBlendMode: BlendMode.darken,
                  height: 300,
                ),
              ),
            ),
          ),
          // fittedbox para que entre el texto y no desborde
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 50.0,
                letterSpacing: 50.0,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
