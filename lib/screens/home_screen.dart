import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/result_screen.dart';
import 'package:flutter_application_1/widgets/custom_app_bar.dart';
import 'package:flutter_application_1/widgets/gender_box.dart';
import 'package:flutter_application_1/widgets/InfoContainer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
 bool isMale=false;
 bool isFemale=false;
 int height=150;
 int weight=60;
 int age=20;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Scaffold(
         appBar:CustomAppBar(),
         body:
         SingleChildScrollView(
           child: Padding(
            padding:EdgeInsets.all(18),
            child:Column(
              children:[
                Row(
                  children: [
                    GenderBox(title: 'Male', icon: Icons.male,
                      onTap:(){
                      setState(() {
                        isFemale=false;
                        isMale=true;
                      });
                      }
                      ,color:isMale?Colors.red : Color(0xff24263B) ,),
                    SizedBox(width: 14),
                    GenderBox(title: 'Female', icon: Icons.female,color:isFemale?Colors.red : Color(0XFF333244),
                      onTap: (){
                      setState(() {
                        isMale=false;
                        isFemale=true;
                      });
                    },),
                  ],
                ),
                SizedBox(height: 30),
                Container(
                  width: double.infinity,
                    height: 180,
                  decoration: BoxDecoration(
                    color: Color(0xff333244),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(height: 10),
                      Text("Height",style: TextStyle(fontSize: 28,color: Colors.white)),
                      SizedBox(height: 8),
                      Text.rich(TextSpan(
                        children: [
                          TextSpan(text: height.toString(),
                          style: TextStyle(fontSize: 50,color: Colors.white,fontWeight: FontWeight.bold)),
                          TextSpan(text: "cm",
                          style: TextStyle(fontSize: 15,color: Colors.white,fontWeight: FontWeight.w500)),
                        ]
                      )
                      ),
                      Slider(
                        min: 0,
                        max: 300,
                        activeColor: Color(0xffE83D67),
                        value: height.toDouble(), onChanged: (value){
                        setState(() {
                          height=value.toInt();
                        });
                      },
                        inactiveColor: Colors.white,
                      thumbColor:Color(0XFFE83D67),
                      )
                    ],
                  ),
                  ),
                SizedBox(height: 30,),
                Row(
                  
                    children: [
                      InfoContainer(title: 'Weight', number: weight,color: Color(0xff24263B),
                      increaseOnTap:(){
                        setState(() {
                          weight++;
                        });
                      },
                         decreaseOnTap:(){
                        if(weight>30){
                          setState(() {
                            weight--;
                          });
                        }
                         }
                      ),
                      SizedBox(width: 18),
                      InfoContainer(title: "Age", number: age,color: Color(0xff333244),
                          increaseOnTap:(){
                        setState(() {
                          age++;
                        });
                          },
                          decreaseOnTap:(){
                        if(age>15){
                          setState(() {
                            age--;
                          });
                        }
                          })
                ],
                ),
              ],
            ),
                   ),
         ),
         bottomNavigationBar:InkWell(
           onTap:(){
             double finalHeight=height/100;
             double bmiResult=weight/pow(finalHeight, 2);
            Navigator.push(context,
              MaterialPageRoute(builder: (context)=> ResultScreen(
                  result: bmiResult,
              )
              ),
            );
           } ,
           child: Container(
            decoration: BoxDecoration(
              color: Color(0xffE83D67),
              borderRadius: BorderRadius.circular(12),
            ),
            height: 80,
            alignment: Alignment.center,

            child: Text("Calculate",style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w600
            ),),
                 ),
         ),
      ),
    );
  }
}
