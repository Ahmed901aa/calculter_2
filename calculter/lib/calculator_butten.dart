import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class calculatorBtn extends StatelessWidget {
  final String txt;
  final Function(String) onPress;
  const calculatorBtn({
    required this.txt,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(

      child: Container(
        height:MediaQuery.of(context).size.height,
        margin: EdgeInsets.all(2),
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0.0)
              )
            ),
            onPressed:(){
          onPress(txt);
        } , child: Text("$txt",style: TextStyle(
          color: Colors.white,
          fontSize: 20.0,
          fontWeight: FontWeight.bold
        ),)),
      ),
    );
  }
}