import 'package:flutter/material.dart';

class EmoticonFace extends StatelessWidget {
  final String emoticon_face;
  const EmoticonFace({required this.emoticon_face,super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 31, 121, 210),
        borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.all(16),
        child: Center(
          child: Text(
            emoticon_face,
            style: TextStyle(fontSize: 28,),))      
    );
  }
}