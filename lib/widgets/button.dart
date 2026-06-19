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
    final bool isDisabled = onPressedButton == null;

    return SizedBox(
      width: widthButton,
      height: heightButton,
      child: ElevatedButton(
        onPressed: onPressedButton,
        style: ElevatedButton.styleFrom(
          backgroundColor: isDisabled ? Colors.grey.shade300 : Colors.black,
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: Text(
          textButton,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isDisabled ? Colors.grey.shade500 : Colors.white,
          ),
        ),
      ),
    );
  }
}
