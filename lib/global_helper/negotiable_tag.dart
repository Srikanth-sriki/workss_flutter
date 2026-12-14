import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../components/size_config.dart';

/// Small "Negotiable" badge shown next to a professional's price.
/// Spec: height 24, padding 4/6, gap 4, bg #F5ECE8,
/// radius top-left 6 + bottom-right 6, accent #F26419.
class NegotiableTag extends StatelessWidget {
  const NegotiableTag({super.key});

  static const Color _accent = Color(0xFFF26419);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: const BoxDecoration(
        color: Color(0xFFF5ECE8),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/home/negotiable.png',
              width: 16, height: 16),
          const SizedBox(width: 4),
          Text(
            'Negotiable'.tr(),
            style: TextStyle(
              color: _accent,
              fontSize: SizeConfig.blockWidth * 3,
              fontWeight: FontWeight.w500,
              fontFamily: "Poppins",
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
