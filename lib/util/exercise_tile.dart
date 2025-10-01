import 'package:flutter/material.dart';

class Exercisetile extends StatelessWidget {
  final icon;
  final String exerciseName;
  final int
  numberOfExercises;
  final color;

  const Exercisetile({super.key,
  required this.icon,
  required this.exerciseName,
required this.numberOfExercises,
required this.color
});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom:12.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(color: Colors.white,
        borderRadius: BorderRadius.circular(16)),
        child:Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                  child: Container(
                    padding: EdgeInsets.all(16),
                    color: color,
                    child: Icon(icon,
                    color: Colors.white,
                   )),
                 ),
                  SizedBox(
                    width: 12,
                ),
                Column(
                  crossAxisAlignment:CrossAxisAlignment.start ,
                  children: [
                    SizedBox(
                      height: 5,
                  ),
                  Text(
                    exerciseName,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
                  Text(
                   // ignore: prefer_interpolation_to_compose_strings
                   numberOfExercises.toString() +
                    ' Exercises',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14,color: Colors.grey),)
                ],),
              ],),
              Icon(Icons.more_horiz),
        ],
      )
                        ),
    );
  }
}