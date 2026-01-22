import 'package:flutter/material.dart';
import 'package:hm_shop/components/Home/HmCategory.dart';
import 'package:hm_shop/components/Home/HmHot.dart';
import 'package:hm_shop/components/Home/HmMoreLIst.dart';
import 'package:hm_shop/components/Home/HmSlider.dart';
import 'package:hm_shop/components/Home/HmSuggestion.dart';
// ignore: depend_on_referenced_packages
// import 'package:hm_shop/components/Home/HmSlider.dart';

class HomeView extends StatefulWidget {
  HomeView({Key? key}) : super(key: key);

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  // 获取滚动容器的内容
  List<Widget> _getScrollChildern() {
    return [
      // 包裹普通widget的
      SliverToBoxAdapter(child: HmSlider()), 
      SliverToBoxAdapter(child: SizedBox(height: 10,)), 
      SliverToBoxAdapter(child: HmCategory()),
      SliverToBoxAdapter(child: SizedBox(height: 10,)), 
      SliverToBoxAdapter(child: HmSuggestion()),
      SliverToBoxAdapter(child: SizedBox(height: 10,)), 
      SliverToBoxAdapter(
  child: Padding(
    padding: EdgeInsets.symmetric(horizontal: 10),
    child: Flex(
      direction: Axis.horizontal,
      children: [
        Expanded(child: HmHot()),
        SizedBox(width: 10),
        Expanded(child: HmHot()),
      ],
    ), // Flex
  ), // Padding
), 
SliverToBoxAdapter(child: SizedBox(height: 10,)), 
HmMoreList(),// SliverToBoxAdapter // SliverToBoxAdapter// SliverToBoxAdapter
 ];
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollChildern()); // sliver家族
  }
}

class Hmcategory {
}