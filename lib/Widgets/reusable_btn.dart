import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../const/colors.dart';

class ReusableButtonWithNoColor extends StatelessWidget {
  const ReusableButtonWithNoColor({
    super.key,
    required this.btnText,
    required this.onTapFunction,
    this.width = 100,
    this.height = 45,
  });
  final String btnText;
  final Function onTapFunction;
  final double width;
  final double height;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTapFunction();
      },
      child: Container(
        // padding: EdgeInsets.all(5),
        width: width,
        height: height,
        decoration: BoxDecoration(
          border: Border.all(color: Primary.primary),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: Text(
            btnText,
            style: TextStyle(fontSize: 12, color: Primary.primary),
          ),
        ),
      ),
    );
  }
}

class ReusableButtonWithColor extends StatelessWidget {
  const ReusableButtonWithColor({
    super.key,
    required this.btnText,
    required this.onTapFunction,
    required this.width,
    required this.height,
    this.radius = 4,
    this.isDisable = false,
  });
  final String btnText;
  final Function onTapFunction;
  final double width;
  final double height;
  final double radius;
  final bool isDisable;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:
          isDisable
              ? null
              : () {
                onTapFunction();
              },
      child: Container(
        // padding: EdgeInsets.all(5),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Primary.primary,
        ),
        child: Center(
          child: Text(
            btnText,
            style: TextStyle(fontSize: 12, color: Colors.white),
          ),
        ),
      ),
    );
  }
}


