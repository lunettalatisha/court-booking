import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback? onPressedButton;
  final double heightButton;
  final double widthButton;

  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressedButton,
    this.heightButton = 50,
    this.widthButton = double.infinity,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthButton,
      height: heightButton,
      child: ElevatedButton(
        onPressed: onPressedButton,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(20)
          )
        ),
        child: Text(textButton, style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.white
        ),),
      ),
    );
  }
}