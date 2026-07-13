import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OptionCard extends StatelessWidget {
  final String iconCardName;
  final String cardName;

  const OptionCard({
    super.key,
    required this.iconCardName,
    required this.cardName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(width: 1, color: Colors.white.withValues(alpha: 0.2)),
        gradient: LinearGradient(
          colors: [
            Color(0xFFA6A1E0).withValues(alpha: 0.3),
            Color(0xFFA1F3FE).withAlpha((0.3 * 255).toInt()),
            // Colors.yellow,
          ],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SvgPicture.asset(iconCardName, height: 30, width: 30, fit: BoxFit.fill),
          ),
          SizedBox(height: 8),
          Text(
            cardName,
            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w400, color: Colors.white),
          ),
          SizedBox(height: 14),
        ],
      ),
    );
  }
}
