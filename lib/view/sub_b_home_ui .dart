import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUi extends StatelessWidget {
  const SubBHomeUi({super.key});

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
        hotlineCard('191', 'เหตุด่วนเหตุร้าย', 'assets/images/Subb01.png'),
        hotlineCard('199', 'แจ้งไฟไหม้ สัตว์เข้าบ้าน', 'assets/images/Subb02.png'),
        hotlineCard('1192', 'สายด่วนรถหาย (ตำรวจแห่งชาติ)', 'assets/images/Subb03.png'),
        hotlineCard('1196', 'อุบัติเหตุทางน้ำ', 'assets/images/Subb04.png'),
        hotlineCard('1300', 'แจ้งคนหาย', 'assets/images/Subb05.png'),
        hotlineCard('1356', 'ศูนย์ปลอดภัยคมนาคม', 'assets/images/Subb06.png'),
        hotlineCard('1554', 'หน่วยแพทย์กู้ชีพ', 'assets/images/Subb07.png'),
        hotlineCard('1646', 'ศูนย์เอราวัณ', 'assets/images/Subb08.png'),
        hotlineCard('1669', 'เจ็บป่วยฉุกเฉิน', 'assets/images/Subb09.png'),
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
          SizedBox(width: 15),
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
