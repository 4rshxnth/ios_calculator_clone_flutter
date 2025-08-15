import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0";
  String history = "";
  double num1 = 0;
  double num2 = 0;
  String operation = "";
  bool resetDisplay = false;

  static const Color darkGray = Color(0xFF333333);
  static const Color lightGray = Color(0xFFA5A5A5);
  static const Color orange = Color(0xFFFE9E0B);

  void onButtonTap(String buttonText) {
    setState(() {
      if (buttonText == "AC") {
        display = "0";
        history = "";
        num1 = 0;
        num2 = 0;
        operation = "";
      } else if (buttonText == "+/-") {
        if (display != "0") {
          display = display.startsWith('-')
              ? display.substring(1)
              : '-$display';
        }
      } else if (buttonText == "%") {
        final value = double.parse(display);
        display = (value / 100).toString();
      } else if (buttonText == ".") {
        if (!display.contains(".")) {
          display = "$display.";
        }
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "×" ||
          buttonText == "÷") {
        num1 = double.parse(display);
        operation = buttonText;
        history = "$display $operation";
        resetDisplay = true;
      } else if (buttonText == "=") {
        if (operation.isNotEmpty) {
          num2 = double.parse(display);
          history = "$history $display =";

          switch (operation) {
            case "+":
              display = (num1 + num2).toString();
              break;
            case "-":
              display = (num1 - num2).toString();
              break;
            case "×":
              display = (num1 * num2).toString();
              break;
            case "÷":
              display = (num1 / num2).toString();
              break;
          }

          if (display.endsWith(".0")) {
            display = display.substring(0, display.length - 2);
          } else if (display.contains(".")) {
            final parts = display.split(".");
            if (parts[1].length > 6) {
              display = double.parse(display).toStringAsFixed(6);
            }
          }

          operation = "";
          resetDisplay = true;
        }
      } else {
        if (resetDisplay || display == "0") {
          display = buttonText;
          resetDisplay = false;
        } else {
          display += buttonText;
        }
      }
    });
  }

  Widget _buildButton(
    String text, {
    Color color = darkGray,
    Color textColor = Colors.white,
  }) {
    final buttonSize = MediaQuery.of(context).size.width / 4 - 12;

    return Container(
      height: buttonSize,
      width: buttonSize,
      margin: const EdgeInsets.all(6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: const CircleBorder(),
          padding: EdgeInsets.zero,
        ),
        onPressed: () => onButtonTap(text),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 32,
            color: textColor,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.only(right: 24, bottom: 8),
                child: Text(
                  history,
                  style: const TextStyle(color: lightGray, fontSize: 28),
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.only(right: 24, bottom: 16),
                child: Text(
                  display,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 64,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 4,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton(
                        "AC",
                        color: lightGray,
                        textColor: Colors.black,
                      ),
                      _buildButton(
                        "+/-",
                        color: lightGray,
                        textColor: Colors.black,
                      ),
                      _buildButton(
                        "%",
                        color: lightGray,
                        textColor: Colors.black,
                      ),
                      _buildButton("÷", color: orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("7"),
                      _buildButton("8"),
                      _buildButton("9"),
                      _buildButton("×", color: orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("4"),
                      _buildButton("5"),
                      _buildButton("6"),
                      _buildButton("-", color: orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("1"),
                      _buildButton("2"),
                      _buildButton("3"),
                      _buildButton("+", color: orange),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildButton("0"),
                      _buildButton("."),
                      _buildButton("=", color: orange),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
