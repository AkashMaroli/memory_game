import 'package:flutter/material.dart';
import 'package:memory_game/core/constants/app_colors.dart';
import 'package:memory_game/core/constants/app_texts.dart';

class PlayButtonWidget extends StatelessWidget {
const  PlayButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        _playButtonClick(
          context
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.appSecondaryColorLight,
        side: BorderSide(color: AppColors.appSecondaryTextColorLight),
      ),
      child: Text(
        'Play',
        style: AppTexts.appTextHeading.copyWith(fontSize: 18),
      ),
    );
  }

  _playButtonClick(BuildContext context) {
    Navigator.pushNamed(context, '/playingScr');
  }
}
