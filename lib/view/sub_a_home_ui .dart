import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUi extends StatelessWidget {
  const SubAHomeUi({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        SizedBox(height: 20),
        Text(
          'สายด่วน\nการเดินทาง',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),
          Center(
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 246, 190, 237),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.car_crash,
              size: 50,
              color: Color.fromARGB(255, 238, 126, 219),
            ),
          ),
        ),
        const SizedBox(height: 20),
        hotlineCard('1146', 'กรมทางหลวงชนบท', 'assets/images/Suba01.png'),
        hotlineCard('1155', 'ตำรวจท่องเที่ยว', 'assets/images/Suba02.png'),
        hotlineCard('1193', 'ตำรวจทางหลวง', 'assets/images/Suba03.png'),
        hotlineCard('1197', 'ข้อมูลจราจร', 'assets/images/Suba04.png'),
        hotlineCard('1348', 'ขสมก.', 'assets/images/Suba05.png'),
        hotlineCard('1490', 'บขส.', 'assets/images/Suba06.png'),
        hotlineCard('1543', 'เส้นทางทางด่วน', 'assets/images/Suba07.png'),
        hotlineCard('1586', 'กรมทางหลวง', 'assets/images/Suba08.png'),
        hotlineCard(
            '1690', 'การรถไฟฟ้าแห่งประเทศไทย', 'assets/images/Suba09.png'),
      ],
    );
  }

  Widget hotlineCard(String number, String title, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey),
      ),
      child: Row(
        children: [
          Image.asset(
            img,
            width: 30,
            height: 30,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              '$number  $title',
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () async {
              final Uri phone = Uri.parse("tel:$number");

              if (await canLaunchUrl(phone)) {
                await launchUrl(phone);
              }
            },
          )
        ],
      ),
    );
  }
}
