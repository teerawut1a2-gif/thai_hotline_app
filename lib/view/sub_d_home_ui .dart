import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUi extends StatelessWidget {
  const SubDHomeUi({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        const SizedBox(height: 20),
        const Text(
          'สายด่วน\nการเดินทาง',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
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
        hotlineCard('1130', 'ไฟฟ้านครหลวง', 'assets/images/Subd01.png'),
        hotlineCard('1129', 'ไฟฟ้าส่วนภูมิภาค', 'assets/images/Subd02.png'),
        hotlineCard('1416', 'ไฟฟ้าฝ่ายผลิต', 'assets/images/Subd03.png'),
        hotlineCard('1125', 'การประปานครหลวง', 'assets/images/Subd04.png'),
        hotlineCard('1662', 'การประปาส่วนภูมิภาค', 'assets/images/Subd05.png'),
        hotlineCard('1242', 'TRUE', 'assets/images/Subd06.png'),
        hotlineCard('1678', 'DTAC', 'assets/images/Subd07.png'),
        hotlineCard('1175', 'AIS', 'assets/images/Subd08.png'),
        hotlineCard('1100', 'TOT', 'assets/images/Subd09.png'),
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
