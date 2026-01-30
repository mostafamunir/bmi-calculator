import 'package:flutter/material.dart';

import '../widgets/custom_app_bar.dart';


class ResultScreen extends StatelessWidget {
  final double result;
  ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12),
            Text("Your Result",style: TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.bold
            ),),
            SizedBox(height: 19),
            Container(
              padding: EdgeInsets.all(70),
              height: 600,
              // width: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff333244),
                borderRadius: BorderRadius.circular(12)
              ),

              child: Column(
                spacing: 30,
                children: [
                Text(getStatusText(),style: TextStyle(
                  color: Color(0XFF21BF73),
                  fontSize: 25,
                  fontWeight: FontWeight.w700

                ),),
                Text(result.toStringAsFixed(1),style: TextStyle(
                  color: Color(0XFFFFFFFF),
                  fontSize: 60,
                  fontWeight: FontWeight.bold
                ),),
                  SizedBox(height: 1),
                Text(statusBody,style: TextStyle(
                  color: Color(0XFF8B8C9E),
                  fontSize: 16,
                  fontWeight: FontWeight.w500
                ),
                  textAlign: TextAlign.center,
                  )
              ],),
            )

          ],
        ),
      ),

    );
  }

  String statusBody="";
  String getStatusText(){
    if(result<18.5){
      statusBody="You are underweight. Try to eat balanced meals and increase calorie intake.";
      return "Underweight";
    }else if(result>18.5&&result<25){
      statusBody="Your weight is normal. Maintain your healthy lifestyle.";
      return"Normal";
    }else if(result>25&&result<30){
      statusBody="You are overweight. Regular exercise and healthy eating are recommended.";
      return"Overweight";
    }else{
      statusBody="You are obese. It's advised to consult a doctor and follow a health plan.";
      return"Obese";
    }
  }
}
