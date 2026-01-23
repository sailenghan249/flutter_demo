import 'package:flutter/material.dart';

class HmHot extends StatefulWidget {
  HmHot({Key? key}) : super(key: key);

  @override
  _HmHotState createState() => _HmHotState();
}

class _HmHotState extends State<HmHot> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: Colors.blue,
      alignment: Alignment.center,
      child: Text('爆款推荐', style: TextStyle(color: Colors.white)),
    ); // Container
  }
}
// import 'package:flutter/material.dart';

// class HmHot extends StatefulWidget {
//   // 使用最新的 super.key 语法
//   const HmHot({super.key});

//   @override
//   State<HmHot> createState() => _HmHotState();
// }

// class _HmHotState extends State<HmHot> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 150,
//       color: Colors.blue,
//       alignment: Alignment.center,
//       // 加上 const 提高渲染效率
//       child: const Text(
//         '爆款推荐', 
//         style: TextStyle(color: Colors.white),
//       ),
//     );
//   }
// }