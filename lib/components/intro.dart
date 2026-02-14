import 'package:flutter/material.dart';

class Intro extends StatelessWidget {
  final String content;
  const Intro({required this.content, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(8.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            children: [
              const Text(
                'Introduction',
                style:
                    TextStyle(fontWeight: FontWeight.bold, fontFamily: "Noto"),
              ),
              Text(content),
            ],
          ),
        ));
  }
}
