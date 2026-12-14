import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../components/colors.dart';
import '../components/size_config.dart';

/// "Negotiable?" checkbox row used under the charges field
/// (register form + edit profile).
class NegotiableCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const NegotiableCheckbox(
      {super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: SizeConfig.blockWidth * 6,
            height: SizeConfig.blockWidth * 6,
            child: Checkbox(
              side: BorderSide(
                  color: COLORS.neutralDarkOne,
                  width: SizeConfig.blockWidth * 0.3),
              checkColor: COLORS.white,
              activeColor: COLORS.primary,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              value: value,
              onChanged: (v) => onChanged(v ?? false),
            ),
          ),
          SizedBox(width: SizeConfig.blockWidth * 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Negotiable?'.tr(),
                  style: TextStyle(
                    color: COLORS.neutralDark,
                    fontSize: SizeConfig.blockWidth * 4,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Poppins",
                  ),
                ),
                Text(
                  "Price is flexible, let's discuss your budget.".tr(),
                  style: TextStyle(
                    color: COLORS.neutralDarkOne,
                    fontSize: SizeConfig.blockWidth * 3.25,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Poppins",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
