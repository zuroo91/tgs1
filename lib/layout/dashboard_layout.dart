import 'package:flutter/material.dart';

import 'package:simmas/widget/sidebar.dart';
import 'package:simmas/screens/dashboard_screen.dart';
import 'package:simmas/screens/magang_screen.dart';
import 'package:simmas/screens/jurnal_screen.dart';

class DashboardLayout extends StatefulWidget {
  const DashboardLayout({super.key});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {

  int currentPage = 0;

  final pages = [
    const DashboardPage(),
    const MagangPage(),
    const JurnalPage(),
  ];

  void changePage(int index){
    setState(() {
      currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Row(
        children: [

          /// SIDEBAR
          Sidebar(
            selected: currentPage,
            onTap: changePage,
          ),

          /// CONTENT
          Expanded(
            child: pages[currentPage],
          )

        ],
      ),

    );

  }
}