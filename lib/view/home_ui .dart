import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:thai_hotline_app/view/about_ui.dart';
import 'package:thai_hotline_app/view/sub_a_home_ui%20.dart';
import 'package:thai_hotline_app/view/sub_b_home_ui%20.dart';
import 'package:thai_hotline_app/view/sub_c_home_ui%20.dart';
import 'package:thai_hotline_app/view/sub_d_home_ui%20.dart';

class HomeUi  extends StatefulWidget {
  const HomeUi ({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}


class _HomeUiState extends State<HomeUi > {

  int selectedIndex = 0;

  List<Widget> screens = [
  SubAHomeUi(),
  SubBHomeUi(),
  SubCHomeUi(),
  SubDHomeUi(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 241, 139, 236),
        centerTitle: true,
        title: Text(
          'สายด่วน THAILAND',
        ),
       
        actions: [
          IconButton(
            icon: Icon(FontAwesomeIcons.infoCircle),
            color: Color.fromARGB(255, 171, 171, 171),
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => AboutUi()));
            },
          ),
        ],
      ),
    bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 255, 88, 238),
        currentIndex: selectedIndex,
        selectedItemColor: Color.fromARGB(255, 207, 45, 196),
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,

        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.road),
            label: 'การเดินทาง',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.ambulance),
            label: 'อุบัติเหตุ-เหตุฉุกเฉิน',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.bank),
            label: 'ธนาคาร',
          ),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.city),
            label: 'สาธารณูปโภค',
          ),
        ],
      ),
       body: screens[selectedIndex],
    );

  }
}