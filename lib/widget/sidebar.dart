import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {

  final int selected;
  final Function(int) onTap;

  const Sidebar({
    super.key,
    required this.selected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width:240,
      color: Colors.white,

      child: Column(
        children: [

          const SizedBox(height:40),

          const Text(
            "SIMMAS",
            style: TextStyle(
              fontSize:22,
              fontWeight: FontWeight.bold
            ),
          ),

          const SizedBox(height:40),

          item(Icons.dashboard,"Dashboard",0),
          item(Icons.work,"Magang",1),
          item(Icons.book,"Approval Jurnal",2),

        ],
      ),
    );
  }

  Widget item(icon,title,index){

    bool active = selected == index;

    return InkWell(
      onTap: ()=> onTap(index),

      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal:10,
          vertical:6
        ),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: active ? const Color(0xff3563E9) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),

        child: Row(
          children: [

            Icon(
              icon,
              color: active?Colors.white:Colors.black54
            ),

            const SizedBox(width:10),

            Text(
              title,
              style: TextStyle(
                color: active?Colors.white:Colors.black87
              ),
            )

          ],
        ),
      ),
    );
  }
}