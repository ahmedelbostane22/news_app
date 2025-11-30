import 'package:flutter/material.dart';

class CustomAppBarWidget extends StatelessWidget {
 final IconData icon;
 final VoidCallback onTap;
 
  const CustomAppBarWidget({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: DecoratedBox(decoration: 
       BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Icon(
             icon,
              color: Colors.black,
            ),
         
          ],
        ),
      ),
      ),
    );
  }
}
