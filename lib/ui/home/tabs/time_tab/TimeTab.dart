import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_c14/style/color_manager.dart';
import 'package:islami_c14/ui/home/tabs/time_tab/widgets/pray_time_widget.dart';
import 'package:islami_c14/ui/home/tabs/time_tab/widgets/time_pray_container_header.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/imeges/time_back.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        child: Column(
          spacing: 16,
          children: [
            Image.asset('assets/imeges/islami.png', width: width * .8),
            Stack(
              children: [
                Image.asset('assets/imeges/time_pray_container.png',
                    width: width),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    spacing: 16,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const TimePrayContainerHeader(),
                      SizedBox(
                        height: height * .16,
                        child: CarouselSlider.builder(
                          itemCount: 10,
                          itemBuilder: (context, index, realIndex) {
                            return const PrayTimeWidget();
                          },
                          options: CarouselOptions(
                            viewportFraction: 0.3,
                            height: height * .16,
                            initialPage: 0,
                            enableInfiniteScroll: false,
                            enlargeCenterPage: true,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SizedBox(width: 64),
                          const Text(
                            'Next Pray - 02:32',
                            style: TextStyle(
                              color: ColorManager.blackColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.volume_up_rounded))
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
