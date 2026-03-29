import 'package:flutter/material.dart';
import 'package:nomou/const/Sizes.dart';

class ReusableWhiteCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final String leadingText;
  final Widget? trailingWidget;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final double borderRadius;
  final Color backgroundColor;
  final bool elevated;

  const ReusableWhiteCard({super.key,
    required this.title,
    required this.subtitle,
    required this.date,
    this.onTap,
    this.trailingWidget,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    this.borderRadius = 12.0,
    this.backgroundColor = Colors.white,
    this.elevated = true, required this.leadingText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(borderRadius),
        onTap: onTap,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: elevated
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ]
                : null,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 60,
                child: Text(
                  leadingText,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              gapW8,
              Container(width: 1, height: 50, color: Colors.grey),
              gapW8,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Subtitle row: indicator dot + subtitle + spacer + date
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                        gapW8,
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        gapW8,
                        Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              trailingWidget??SizedBox.shrink()
            ],
          ),
        ),
      ),
    );
  }
}
