import 'package:flutter/material.dart';


class InfoContainer extends StatelessWidget {
  final String title;
  final int number;
  final void Function()? increaseOnTap;
  final void Function()? decreaseOnTap;
  final Color? color;

  const InfoContainer({super.key, required this.title, required this.number, this.increaseOnTap, this.decreaseOnTap, this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.only(top: 2,bottom: 21),
        height: 210,
        width: 155,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color:color
        ),
        child:Column(
          children: [
            SizedBox(height: 20,),
            Text(title,style:TextStyle(
                fontSize: 20,
                color: Colors.white
            ) ,),
            Text(number.toString(),style:TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white
            ) ,),
            SizedBox(height: 10,),
            Expanded(
              child: Row(
                children: [
                  
                  SizedBox(width: 25),
                  FloatingActionButton.small(
                    heroTag: "$title remove",
                    onPressed: decreaseOnTap,
                    backgroundColor: Color(0xff8B8C9E),
                    shape:RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)
                    ) ,
                    child: Icon(Icons.remove,color: Colors.white),
                  ),
                  SizedBox(width: 25),
                  FloatingActionButton.small(
                    heroTag: "$title add",
                    onPressed: increaseOnTap,
                    backgroundColor: Color(0xff8B8C9E),
                    shape:RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100)
                    ) ,
                    child: Icon(Icons.add,color: Colors.white),
                  )
                ],
              ),
            )
          ],
        ) ,
      ),
    );
  }
}
