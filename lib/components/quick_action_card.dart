import 'package:bayitooutlet/utils/custom_color.dart';
import 'package:flutter/material.dart';

class QuickActionCard extends StatelessWidget {
  final String? asset;
  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool? isSelected;

  const QuickActionCard({
    super.key,
    this.asset,
    required this.icon,
    required this.title,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected == true ? CustomColors.secondary : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: Colors.grey.shade200,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xffF5F5F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: asset != null ? Image.asset(
                "assets/images/${asset}.jpeg",
                width: 24,
                height: 24,
              )
             : Icon(
      icon,
        color: const Color(0xff3B302A),
        size: 24
      ),
    ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style:  TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected == true ? CustomColors.primary : Color(0xff2F2F2F),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}