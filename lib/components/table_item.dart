import 'package:flutter/material.dart';
import 'image_carousel_component.dart';

class TableItem extends StatelessWidget {
  final String tableNumber;
  final String seats;
  final List<String> images;
  final String status;
  final Color statusColor;
  final VoidCallback? onTap;
  final bool vip;
  final bool party99;

  const TableItem({
    super.key,
    required this.tableNumber,
    required this.seats,
    required this.images,
    required this.status,
    required this.statusColor,
    this.onTap,
    required this.vip,
    required this.party99
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: ImageCarouselComponent(
                imageUrls: images,
                height: 80,
                width: 80,
                borderRadius: 12,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tableNumber,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      if(vip) Image.asset("assets/images/VIP.png",width: 50,height:  50,),
                      if(party99) Image.asset("assets/images/party99_tag.png",width:  50,height:  50,),
                    ],
                  ),
                  if(party99) const SizedBox(height: 8),
                  Text(
                    seats,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(.15),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18)
          ],
        ),
      ),
    );
  }
}
