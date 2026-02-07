import 'package:flutter/material.dart';
import 'package:assigment_islami/app_assets.dart';
import 'package:assigment_islami/app_colors.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedToggle = 0;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(image: DecorationImage(image: AssetImage(AppAssets.radioBackground), fit: BoxFit.fill)),
      child: Column(
        children: [
          const SizedBox(height: 40),
          Image.asset(AppAssets.header, height: size.height * 0.15),
          const SizedBox(height: 10),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(color: Colors.black.withAlpha(153), borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Expanded(child: toggleButton("Radio", 0)),
                Expanded(child: toggleButton("Reciters", 1)),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 5, // عدد افتراضي للعرض
              itemBuilder: (context, index) => itemContainer(selectedToggle == 0 ? "Radio Name $index" : "Reciter Name $index", index),
            ),
          ),
        ],
      ),
    );
  }

  Widget toggleButton(String title, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedToggle = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: selectedToggle == index ? AppColors.primary : Colors.transparent, borderRadius: BorderRadius.circular(12)),
        child: Text(title, textAlign: TextAlign.center, style: TextStyle(color: selectedToggle == index ? Colors.black : Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget itemContainer(String name, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      height: 135,
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
      child: Stack(
        children: [
          Positioned(bottom: 0, left: 0, right: 0, child: Opacity(opacity: index % 2 == 0 ? 0.3 : 0.2, child: index % 2 == 0 ? Image.asset(AppAssets.hadethFooter, fit: BoxFit.cover, height: 90) : buildWaveform())),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 45),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.volume_up_rounded, color: Colors.black, size: 35),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildWaveform() {
    return SizedBox(
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(40, (i) => Container(width: 2, height: (15 + (i % 5 * 10) + (i % 3 * 5)).toDouble(), decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(5)))),
      ),
    );
  }
}
