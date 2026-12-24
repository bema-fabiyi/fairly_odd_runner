import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({
    super.key,
    required this.title,
    required this.content,
    required this.option1,
    required this.option2,
    required this.onOption1,
    required this.onOption2,
  });

  final String title;
  final String content;
  final String option1;
  final String option2;
  final void Function() onOption1;
  final void Function() onOption2;

  final TextStyle _textStyle = const TextStyle(
    fontSize: 25,
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontFamily: 'Tiny5',
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 500,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.brown,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: _textStyle.copyWith(fontSize: 35),
          ),
          const SizedBox(height: 15),
          Text(
            content,
            style: _textStyle,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: onOption1,
                child: Text(
                  option1,
                  style: _textStyle,
                ),
              ),
              const SizedBox(width: 15),
              const SizedBox(
                height: 25,
                child: VerticalDivider(
                  //thickness: 3,
                  color: Colors.white54,
                ),
              ),
              const SizedBox(width: 15),
              TextButton(
                onPressed: onOption2,
                child: Text(
                  option2,
                  style: _textStyle,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
