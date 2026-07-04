import 'package:flutter/material.dart';
import 'package:flutter_calculator/styled_button.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String display = "0";
  String firstNumber = "";
  String operator = "";
  bool isOperatorPressed = false;

  void numberPressed(String number) {
    setState(() {
      if (display == "0") {
        display = number;
      } else {
        display = display + number;
      }
    });
  }

  void operatorPressed(String op) {
    if (isOperatorPressed) {
      return;
    }
    setState(() {
      firstNumber = display;
      operator = op;
      display = "0";
      isOperatorPressed = true;
    });
  }

  void calculate() {
    double num1 = double.parse(firstNumber);
    double num2 = double.parse(display);

    double result = 0;

    if (operator == "+") {
      result = num1 + num2;
    } else if (operator == "-") {
      result = num1 - num2;
    } else if (operator == "*") {
      result = num1 * num2;
    } else if (operator == "/") {
      result = num1 / num2;
    }

    setState(() {
      if (result % 1 == 0) {
        display = result.toInt().toString();
      } else {
        display = result.toString();
      }
      firstNumber = "";
      operator = "";
      isOperatorPressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Calculator",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 186, 168, 227),
        foregroundColor: const Color.fromARGB(255, 38, 18, 93),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              width: 800,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 217, 205, 247),
                borderRadius: BorderRadius.circular(300),
              ),

              child: Text(
                display,
                textAlign: TextAlign.end,
                style: GoogleFonts.poppins(
                  color: Color.fromARGB(255, 38, 13, 109),
                  fontSize: 35,
                ),
              ),
            ),
            Expanded(child: SizedBox()),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StyledButton(
                  text: ('7'),
                  onPressed: () {
                    numberPressed("7");
                  },
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("8");
                  },
                  text: ('8'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("9");
                  },
                  text: ('9'),
                ),
                StyledButton(
                  onPressed: () {
                    operatorPressed("+");
                  },
                  text: ('+'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StyledButton(
                  onPressed: () {
                    numberPressed("4");
                  },
                  text: ('4'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("5");
                  },
                  text: ('5'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("6");
                  },
                  text: ('6'),
                ),
                StyledButton(
                  onPressed: () {
                    operatorPressed("-");
                  },
                  text: ('-'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StyledButton(
                  onPressed: () {
                    numberPressed("1");
                  },
                  text: ('1'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("2");
                  },
                  text: ('2'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("3");
                  },
                  text: ('3'),
                ),
                StyledButton(
                  onPressed: () {
                    operatorPressed("*");
                  },
                  text: ('*'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                StyledButton(
                  onPressed: () {
                    setState(() {
                      display = "0";
                    });
                  },
                  text: ('C'),
                ),
                StyledButton(
                  onPressed: () {
                    numberPressed("0");
                  },
                  text: ('0'),
                ),
                StyledButton(
                  onPressed: () {
                    calculate();
                  },
                  text: ('='),
                ),
                StyledButton(
                  onPressed: () {
                    operatorPressed("/");
                  },
                  text: ('/'),
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
