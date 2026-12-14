import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../components/colors.dart';
import '../../components/size_config.dart';

/// Shared shell for the identity-verification banners shown on the
/// "Select User type" screen.
///
/// Spec: 372 x 72, padding L8 / T8 / R16 / B8, gap 8, radius 12,
/// 1.5px border, white background.
class _VerificationBanner extends StatelessWidget {
  final Color borderColor;
  final Color iconBackground;
  final String iconAsset;
  final List<Widget> content;
  final VoidCallback? onTap;

  const _VerificationBanner({
    required this.borderColor,
    required this.iconBackground,
    required this.iconAsset,
    required this.content,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 72,
          padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 1.5),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 56,
                  height: 56,
                  color: iconBackground,
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(iconAsset, fit: BoxFit.contain),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: content,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _title(String text) => Text(
      text.tr(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: COLORS.neutralDark,
        fontSize: SizeConfig.blockWidth * 3.5,
        height: 1.2,
        fontWeight: FontWeight.w500,
        fontFamily: "Poppins",
      ),
    );

Widget _subtitle(String text) => Text(
      text.tr(),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: COLORS.neutralDarkOne,
        fontSize: SizeConfig.blockWidth * 3,
        height: 1.2,
        fontWeight: FontWeight.w400,
        fontFamily: "Poppins",
      ),
    );

Widget _link(String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text.tr(),
          style: TextStyle(
            color: COLORS.primary,
            fontSize: SizeConfig.blockWidth * 3.5,
            height: 1.2,
            fontWeight: FontWeight.w500,
            fontFamily: "Poppins",
          ),
        ),
        const SizedBox(width: 4),
        Icon(Icons.keyboard_double_arrow_right_rounded,
            size: SizeConfig.blockWidth * 4.5, color: COLORS.primary),
      ],
    );

/// 1) Not verified yet - orange border.
class VerifyIdentityBanner extends StatelessWidget {
  final VoidCallback? onGetVerified;
  const VerifyIdentityBanner({super.key, this.onGetVerified});

  @override
  Widget build(BuildContext context) {
    return _VerificationBanner(
      borderColor: const Color(0x33F26419), // #F26419 @ 20%
      iconBackground: const Color(0xFFFBEFE9),
      iconAsset: 'assets/images/login/verify_pending.png',
      onTap: onGetVerified,
      content: [
        _title('Verify your identity to build trust.'),
        const SizedBox(height: 4),
        _link('Get verified'),
      ],
    );
  }
}

/// 2) Verification failed - red border.
class VerifyIdentityFailedBanner extends StatelessWidget {
  final VoidCallback? onTryAgain;
  const VerifyIdentityFailedBanner({super.key, this.onTryAgain});

  @override
  Widget build(BuildContext context) {
    return _VerificationBanner(
      borderColor: const Color(0x33F8333C), // #F8333C @ 20%
      iconBackground: const Color(0xFFFCE9E9),
      iconAsset: 'assets/images/login/verify_failed.png',
      onTap: onTryAgain,
      content: [
        _title("We couldn't verify your identity."),
        _subtitle('Please check your details and try again.'),
        _link('Try again'),
      ],
    );
  }
}

/// 3) Verified - green border.
class VerifyIdentitySuccessBanner extends StatelessWidget {
  const VerifyIdentitySuccessBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return _VerificationBanner(
      borderColor: const Color(0x3304CA00), // #04CA00 @ 20%
      iconBackground: const Color(0xFFEAF7E8),
      iconAsset: 'assets/images/login/verify_success.png',
      content: [
        _title('Your identity is verified successfully!'),
      ],
    );
  }
}
