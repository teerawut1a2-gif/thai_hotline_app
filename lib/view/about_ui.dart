import 'package:flutter/material.dart';

class AboutUi extends StatefulWidget {
  const AboutUi({super.key});

  @override
  State<AboutUi> createState() => _AboutUiState();
}

class _AboutUiState extends State<AboutUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 241, 139, 236),
        centerTitle: true,
        title: const Text('สายด่วน THAILAND'),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 20),

              Text(
                "ผู้จัดทำ",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 20),

              // โลโก้มหาวิทยาลัย
              Container(
                width: 120,
                height: 120,
                color: Colors.grey[300],
                child: Image.asset(
                  'assets/images/SAU.png',
                ),
              ),

              SizedBox(height: 10),

              Text(
                "มหาวิทยาลัยเอเชียอาคเนย์",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 30),

              // รูปโปรไฟล์
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey,
                    width: 3,
                  ),
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/ME.png'),
                ),
              ),
              SizedBox(height: 20),

              Text(
                "รหัสนักศึกษา 6619410062",
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 8),

              Text(
                "ชื่อ-สกุลนักศึกษา\nนายธีรวุฒิ อิทร์เผ่าพงษ์",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 8),

              Text(
                "อีเมลนักศึกษา\ns6619410062@sau.ac.th",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 8),

              Text(
                "ชื่อสาขาวิชา\nคอมพิวเตอร์",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 8),

              Text(
                "ชื่อคณะ\nวิศวะ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
