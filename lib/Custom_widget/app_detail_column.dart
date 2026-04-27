import 'package:flutter/material.dart';

class DetailsColumn extends StatelessWidget {
  const DetailsColumn({super.key,required this.title, required this.count});
  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style:
        TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black54),),

        SizedBox(height: 5),
        Text(count,
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87
          ),),
      ],
    );
  }
}
