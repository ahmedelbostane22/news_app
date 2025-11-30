import 'package:flutter/material.dart';

class TitleHeadlines extends StatelessWidget {
  final String title;
  final VoidCallback? onPress;
  final String textbutton = 'See All';
  const TitleHeadlines({super.key, required this.title, this.onPress});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        
        TextButton(
          child:  Text(textbutton),
          style: TextButton.styleFrom(
            foregroundColor: Colors.black,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
