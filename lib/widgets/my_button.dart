import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final Color color;
  final String title;
  final VoidCallback onpressed;

  const MyButton({
    super.key,
    required this.color,
    required this.title,
    required this.onpressed,
  });

  Widget build(BuildContext context) {
    return Material(
      elevation: 5,
      color: color,
      borderRadius: BorderRadius.circular(10),
      child: MaterialButton(onPressed: onpressed, child: Text(title)),
    );
  }
}
