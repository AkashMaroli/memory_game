import 'package:flutter/material.dart';
import 'package:memory_game/core/constants/app_colors.dart';
import 'package:memory_game/core/constants/app_texts.dart';
import 'package:memory_game/ui/widget/play_button_widget.dart';

class GameOverviewScreen extends StatelessWidget {
  GameOverviewScreen();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: AppColors.appPrimaryColorLight,
      appBar: AppBar(backgroundColor: AppColors.appPrimaryColorLight),
      body: Center(
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            Text(
              ' Match ',
              style: AppTexts.appTextHeading,
              textAlign: TextAlign.center,
            ),
            Text(
              ' maker',
              style: AppTexts.appTextHeading,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 50),
            Text(
              'Pairs are made in Matchmaker \nheaven. Start matching!',
              textAlign: TextAlign.center,
              style: AppTexts.appTextHeading.copyWith(wordSpacing: 2,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 20,),
            PlayButtonWidget(),
              SizedBox(height: 20,),
              Text('Best of luck',style:AppTexts.appTextHeading.copyWith(wordSpacing: 2,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ) ,),
          ],
        ),
      ),
    );
  }
}
