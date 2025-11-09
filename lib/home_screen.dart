import 'package:bmi_cal/constant.dart';
import 'package:bmi_cal/second_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int height = 120;
  int weight = 50;
  int age = 20;
  Color maleColour = Color(0xff033e66);
  Color femaleColour = Color(0xff033e66);

  void calculateBMI() {
    double heightInMeters = height / 100.0;
    int bmi = (weight / (heightInMeters * heightInMeters)).round();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(bmiResult: bmi),
      ),
    );
  }

  void selectGender({required bool isMale}) {
    if (isMale) {
      setState(() {
        maleColour = blueColor;
        femaleColour = selectedColour;
      });
    } else {
      setState(() {
        femaleColour = blueColor;
        maleColour = selectedColour;
      });
    }
  }

  addSubAge({required bool isAdd}) {
    if (isAdd) {
      setState(() {
        age++;
      });
    } else {
      setState(() {
        age--;
      });
    }
  }

  addSubWeight({required bool isAdd}) {
    if (isAdd) {
      setState(() {
        weight++;
      });
    } else {
      setState(() {
        weight--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text(
              "BMI Calculator",
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: backgroundColor),
        backgroundColor: darkBlueColour,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                  child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => selectGender(isMale: true),
                      child: ReusableCard(
                        colour: maleColour,
                        cardChild: const Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: FaIcon(
                                FontAwesomeIcons.mars,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Male",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => selectGender(isMale: false),
                      child: ReusableCard(
                        colour: femaleColour,
                        cardChild: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: FaIcon(
                                FontAwesomeIcons.venus,
                                color: Colors.white,
                                size: 80,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Female",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              )),
              Expanded(
                  child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      colour: blueColor,
                      cardChild: Column(children: [
                        Text(
                          "Height",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "${height}",
                              style: numberTextStyle,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("cm", style: numberTextStyle),
                            ),
                            SizedBox(height: 20),
                            SliderTheme(
                              data: SliderThemeData(
                                thumbShape: RoundSliderThumbShape(
                                    enabledThumbRadius: 15),
                                overlayShape:
                                    RoundSliderOverlayShape(overlayRadius: 30),
                              ),
                              child: Slider(
                                  min: 120,
                                  max: 200,
                                  activeColor: Colors.white,
                                  thumbColor: Colors.pink,
                                  inactiveColor: Colors.white70,
                                  value: height.toDouble(),
                                  onChanged: (double value) {
                                    setState(() {
                                      height = value.toInt();
                                    });
                                  }),
                            )
                          ],
                        )
                      ]),
                    ),
                  ),
                ],
              )),
              Expanded(
                  child: Row(
                children: [
                  Expanded(
                    child: ReusableCard(
                      colour: blueColor,
                      cardChild: Column(
                        children: [
                          Text(
                            "Age",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "$age",
                            style: numberTextStyle,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              RoundButton(
                                  icon: Icons.add,
                                  onPressed: () => {
                                        setState(() {
                                          addSubAge(isAdd: true);
                                        })
                                      }),
                              SizedBox(width: 10),
                              RoundButton(
                                  icon: Icons.remove,
                                  onPressed: () => {
                                        setState(() {
                                          addSubAge(isAdd: false);
                                        })
                                      }),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ReusableCard(
                      colour: blueColor,
                      cardChild: Column(
                        children: [
                          Text(
                            "Weight",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "$weight",
                            style: numberTextStyle,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              RoundButton(
                                  icon: Icons.add,
                                  onPressed: () => {addSubWeight(isAdd: true)}),
                              SizedBox(width: 10),
                              RoundButton(
                                icon: Icons.remove,
                                onPressed: () => {
                                  setState(() {
                                    addSubWeight(isAdd: false);
                                  })
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              GestureDetector(
                onTap: calculateBMI,
                child: Container(
                  height: 55,
                  margin: const EdgeInsets.all(10),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Calculate Your BMI",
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
        ));
  }
}

class ReusableCard extends StatelessWidget {
  const ReusableCard({
    super.key,
    required this.colour,
    required this.cardChild,
  });

  final Color colour;
  final Widget cardChild;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colour,
        borderRadius: BorderRadius.circular(10),
      ),
      child: cardChild,
    );
  }
}

class RoundButton extends StatelessWidget {
  RoundButton({super.key, required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      child: Icon(
        icon,
        color: Colors.white,
      ),
      onPressed: onPressed,
      elevation: 0.6,
      constraints: BoxConstraints.tightFor(
        width: 56,
        height: 56,
      ),
      shape: CircleBorder(),
      fillColor: selectedColour,
    );
  }
}
