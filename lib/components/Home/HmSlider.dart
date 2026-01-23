import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hm_shop/viewmodels/home.dart';

class HmSlider extends StatefulWidget {
  final List<BannerItem> bannerList;
  HmSlider({Key? key, required this.bannerList}) : super(key: key);

  @override
  _HmSliderState createState() => _HmSliderState();
}

class _HmSliderState extends State<HmSlider> {
  Widget _getSlider() {
  // 在Flutter中获取屏幕宽度的方法
  final double screenWidth = MediaQuery.of(context).size.width; // 屏幕宽度
  // 返回轮播图插件
  // 根据数据渲染的不同的轮播选项
  return CarouselSlider(
    items: List.generate(widget.bannerList.length, (int index) {
      return Image.network(
        widget.bannerList[index].imgUrl,
        fit: BoxFit.cover,
        width: screenWidth,
      ); // Image.network
    }), // List.generate
    options: CarouselOptions(
      viewportFraction: 1,
       autoPlay: true,
       autoPlayInterval: Duration(seconds: 1)
       ),
  ); // CarouselSlider
}
  @override
  Widget build(BuildContext context) {
    return Stack(children: [_getSlider()],);
  }
}