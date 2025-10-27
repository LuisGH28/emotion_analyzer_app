import 'package:flutter/material.dart';

class EmotionCat extends StatelessWidget {
  final String emotion;

  const EmotionCat({super.key, required this.emotion});

  String getAsset() {
    switch (emotion.toLowerCase()) {
      case 'feliz':
        return 'assets/images/cat_happy.png';
      case 'triste':
        return 'assets/images/cat_sad.png';
      case 'enojado':
        return 'assets/images/cat_angry.png';
      case 'sorprendido':
        return 'assets/images/cat_surprised.png';
      case 'asustado':
        return 'assets/images/cat_fear.png';
      case 'disgustado':
        return 'assets/images/cat_disgust.png';
      default:
        return 'assets/images/cat_neutral.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      getAsset(),
      height: 200,
      fit: BoxFit.contain,
    );
  }
}
