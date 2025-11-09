import 'package:bmi_cal/constant.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int bmiResult;
  const ResultScreen({super.key, required this.bmiResult});

  @override
  Widget build(BuildContext context) {
    return _ResultScreen(bmiResult: bmiResult);
  }
}

class _ResultScreen extends StatefulWidget {
  final int bmiResult;
  const _ResultScreen({super.key, required this.bmiResult});

  @override
  State<_ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<_ResultScreen> {
  Color bmiColor = Colors.white;
  String bmiText = "Normal";
  String bmiImage = 'images/normal.png';

  @override
  void initState() {
    super.initState();
    updateUI();
  }

  void updateUI() {
    var bmi = widget.bmiResult;

    if (bmi < 18) {
      bmiColor = Colors.yellow;
      bmiText = "Underweight";
      bmiImage = 'images/underweight.png';
    } else if (bmi >= 18 && bmi < 24.9) {
      bmiColor = Colors.green;
      bmiText = "Normal";
      bmiImage = 'images/normal.png';
    } else if (bmi >= 25 && bmi < 29.9) {
      bmiColor = Colors.orange;
      bmiText = "Overweight";
      bmiImage = 'images/overweight.png';
    } else if (bmi >= 30 && bmi < 34.9) {
      bmiColor = Colors.red;
      bmiText = "Obese";
      bmiImage = 'images/obese.png';
    } else {
      bmiColor = Colors.purple;
      bmiText = "Extremely Obese";
      bmiImage = 'images/extreme.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(backgroundColor: darkBlueColour),
      backgroundColor: darkBlueColour,
      body: Column(
        children: [
          Container(
            width: width,
            height: 190,
            decoration: BoxDecoration(
              color: blueColor,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Your BMI Result", style: textStyle),
                Text("${widget.bmiResult}", style: numberTextStyle),
                Text(
                  bmiText,
                  style: TextStyle(
                    color: bmiColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Image.asset(bmiImage, height: height * 0.49),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              height: 55,
              margin: const EdgeInsets.all(10),
              width: width,
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "CALCULATE AGAIN",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
