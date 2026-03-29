import 'package:flutter/material.dart';
import 'package:nomou/const/colors.dart';

import '../const/Sizes.dart';


class ReusableLogo extends StatelessWidget {
  const ReusableLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo_icon.png', width: 40,height: 40,),
            gapW10,
            Text(
              'Gheras    ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Primary.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
