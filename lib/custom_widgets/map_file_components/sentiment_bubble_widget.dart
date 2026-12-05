import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class SentimentBubble extends StatelessWidget {
  final String mood;
  final String icon;
  final int index;
  final int selectedIndex;
  final VoidCallback? onTap;

  const SentimentBubble({
    Key? key,
    required this.mood,
    required this.icon,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: index == selectedIndex
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(icon, style: setBiggerTitleStyle(context))
                      .animate()
                      .scaleXY(end: 1.15, curve: Curves.easeOutBack)
                      .elevation(end: 17, color: Colors.grey.shade200),
                  Text(
                    mood,
                    style: setTitleStyle(context),
                  )
                ],
              )
            : Text(
                icon,
                style: setBigTitleStyle1(context),
              ),
      ),
    );
  }
}
