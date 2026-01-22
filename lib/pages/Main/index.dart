import 'package:flutter/material.dart';
import 'package:hm_shop/pages/Cart/index.dart';
import 'package:hm_shop/pages/Category/index.dart';
import 'package:hm_shop/pages/Home/index.dart';
import 'package:hm_shop/pages/Mine/index.dart';

//主页面
class MainPage extends StatefulWidget {
  MainPage({Key? key}) : super(key: key);

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // 定义数据 根据数据进行渲染4个导航
  // 一般应用程序的导航是固定的
  final List<Map<String, String>> _tabList = [
    {
      "icon": "lib/assets/home-6-line.png", // 正常显示的图标
      "active_icon": "lib/assets/home-6-fill.png", // 激活显示的图标
      "text": "ပင်မ",
    },
    {
      "icon": "lib/assets/menu-line.png", // 正常显示的图标
      "active_icon": "lib/assets/menu-fill.png", // 激活显示的图标
      "text": "အမျိုးအစား",
    },{
      "icon": "lib/assets/shopping-cart-line.png", // 正常显示的图标
      "active_icon": "lib/assets/shopping-cart-fill.png", // 激活显示的图标
      "text": "စျေးဝယ်",
    },{
      "icon": "lib/assets/user-line.png", // 正常显示的图标
      "active_icon": "lib/assets/user-fill.png", // 激活显示的图标
      "text": "ကိုယ်ရေး",
    }
  ];
  int _currenindex = 0;

  List<BottomNavigationBarItem> _getTabBarWidget() {
  return List.generate(_tabList.length, (int index) {
    return BottomNavigationBarItem(
      icon: Image.asset(_tabList[index]["icon"]!, width: 30, height: 30),
      activeIcon: Image.asset(_tabList[index]["active_icon"]!, width: 30, height: 30),
      label: _tabList[index]['text'],
    ); // BottomNavigationBarItem
  }); // List.generate
}
  List <Widget> _getChildren(){
     return [HomeView(), CategoryView(), CartView(), MineView()];
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: SafeArea(
      child: IndexedStack(
        index: _currenindex,
        children: _getChildren(),
      )
    ),
    bottomNavigationBar: BottomNavigationBar(
      showUnselectedLabels: true,
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black,
      onTap: (int index) {
        print(index);
        _currenindex =index;
        setState(() {
          
        });
      },
      currentIndex: _currenindex,
      items: _getTabBarWidget()),
  ); // Scaffold
  }
}