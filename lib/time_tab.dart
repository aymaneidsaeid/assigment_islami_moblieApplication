import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:assigment_islami/app_assets.dart';
import 'package:assigment_islami/app_colors.dart';
import 'package:assigment_islami/app_styles.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  int _currentIndex = 0;
  bool isMuted = false;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    List<String> pNames = ["Fajr", "Sunrise", "Dhuhr", "Asr", "Maghrib", "Isha"];
    List<String> pTimes = ["05:00", "06:30", "12:00", "03:30", "06:00", "07:30"];

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage(AppAssets.timeBackground), fit: BoxFit.fill),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 40),
          Center(child: Image.asset(AppAssets.header, height: size.height * 0.12)),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.brown.withAlpha(204), borderRadius: BorderRadius.circular(40)),
                  ),
                ),
                Image.asset(AppAssets.timeCard, width: double.infinity, fit: BoxFit.fitWidth),
                Positioned.fill(
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Column(children: [Text("16 Jul,", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Text("2024", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))]),
                            Column(children: [Text("Pray Time", style: AppStyles.prayerLabelStyle.copyWith(fontSize: 13)), Text("Tuesday", style: AppStyles.prayerDayNameStyle.copyWith(fontSize: 15))]),
                            const Column(children: [Text("10 Muh,", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)), Text("1446", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))]),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      CarouselSlider.builder(
                        itemCount: pNames.length,
                        options: CarouselOptions(
                          height: 130,
                          viewportFraction: 0.32,
                          initialPage: _currentIndex,
                          enlargeCenterPage: true,
                          enlargeStrategy: CenterPageEnlargeStrategy.scale,
                          onPageChanged: (index, reason) => setState(() => _currentIndex = index),
                        ),
                        itemBuilder: (context, index, realIndex) {
                          bool isSelected = _currentIndex == index;
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(AppAssets.prayerCard, fit: BoxFit.contain, color: isSelected ? null : Colors.black.withAlpha(51), colorBlendMode: isSelected ? null : BlendMode.dstIn),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(pNames[index].toUpperCase(), style: AppStyles.prayerCardNameStyle.copyWith(color: isSelected ? Colors.white : Colors.black)),
                                  Text(pTimes[index], style: AppStyles.prayerCardTimeStyle.copyWith(color: isSelected ? Colors.white : Colors.black, fontSize: 22)),
                                  Text(index == 0 ? "AM" : "PM", style: AppStyles.prayerCardAmPmStyle.copyWith(color: isSelected ? Colors.white : Colors.black)),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(width: 40),
                            Expanded(child: Text("Next Pray - ${pTimes[(_currentIndex + 1) % pNames.length]}", textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
                            GestureDetector(onTap: () => setState(() => isMuted = !isMuted), child: Icon(isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded, size: 22)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
