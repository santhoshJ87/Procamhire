import 'package:flutter/material.dart';

class SmallLogo extends StatelessWidget {
  const SmallLogo({super.key});
  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: Alignment.topRight,
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text.rich(TextSpan(text: 'Pro', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), children: [TextSpan(text: 'Cam', style: TextStyle(color: Colors.red))])),
        Text('HIRE', style: TextStyle(fontSize: 8, letterSpacing: 2, fontWeight: FontWeight.w500)),
      ]),
    );
  }
}

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key});
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)), child: const Icon(Icons.arrow_back, size: 20, color: Colors.black)),
      onPressed: () => Navigator.pop(context),
    );
  }
}

class TabItem extends StatelessWidget {
  final String text;
  final bool isSelected;
  const TabItem({super.key, required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isSelected ? Colors.red : Colors.grey)),
        if (isSelected) Container(margin: const EdgeInsets.only(top: 4), width: 40, height: 2, color: Colors.red)
      ],
    );
  }
}