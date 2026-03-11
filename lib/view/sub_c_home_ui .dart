import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUi extends StatelessWidget {
  const SubCHomeUi({super.key});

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
        hotlineCard('1333', 'ธนาคารกรุงเทพ', 'assets/images/Subc01.png'),
        hotlineCard('1115', 'ธนาคารออมสิน', 'assets/images/Subc02.png'),
        hotlineCard('02 888 8888', 'ธนาคารกสิกรไทย', 'assets/images/Subc03.png'),
        hotlineCard('02 111 1111', 'ธนาคารกรุงไทย', 'assets/images/Subc04.png'),
        hotlineCard('1572', 'ธนาคารกรุงศรีอยุธยา', 'assets/images/Subc05.png'),
        hotlineCard('1428', 'ธนาคารทหารไทยธนชาต (TTB)', 'assets/images/Subc06.png'),
        hotlineCard('1588', 'CitiBank', 'assets/images/Subc07.png'),
        hotlineCard('1327', 'LH Bank', 'assets/images/Subc08.png'),
        hotlineCard('02 645 9000', 'ธนาคารอาคารสงเคราะห์ (GH Bank)','assets/images/Subc09.png'),
        hotlineCard('02 777 7777', 'SCB ไทยพาณิชย์', 'assets/images/Subc10.png'),
        hotlineCard('02 165 5555', 'Kiatnakin Phatra Bank', 'assets/images/Subc11.png'),
        hotlineCard('02 697 5454', 'ธนาคารไทยเครดิต', 'assets/images/Subc12.png'),
        hotlineCard('02 285 1555', 'UOB', 'assets/images/Subc13.png'),
        hotlineCard('02 633 6000', 'TISCO', 'assets/images/Subc14.png'),
        hotlineCard('02 204 2766', 'ธนาคารอิสลามแห่งประเทศไทย','assets/images/Subc15.png'),
        hotlineCard('02 626 7777', 'CIMB Thai', 'assets/images/Subc16.png'),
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
