import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final Function()? onPressed;
  final Widget? child;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const CustomButton({
    super.key,
    this.onPressed,
    this.child,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SizedBox(
        height: 50,
        width: MediaQuery.of(context).size.width * 0.98,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor: backgroundColor ?? const Color.fromARGB(255, 2, 35, 52),
            foregroundColor: foregroundColor, // Fixed here
          ),
          onPressed: onPressed,
          child: child,
        ),
      ),
    );
  }
}

