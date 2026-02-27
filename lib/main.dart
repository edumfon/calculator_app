import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  bool isDark = true;
  String display = "0";        // What the user sees
  String firstOperand = "";    // First number
  String operator = "";        // + - * /
  String secondOperand = "";   // Second number

Color get backgroundColor => isDark ? Colors.black : Colors.white;
Color get textColor => isDark ? Colors.white : Colors.black;
Color get buttonColor => isDark ? Colors.grey : Colors.blueGrey;
Color get operatorColor => isDark ? Colors.orange : Colors.deepOrange;
  
  
  
  
  // Handles number button presses
  void onNumberPress(String value) {
    setState(() {
      if (operator.isEmpty) {
        // Building the first operand
        firstOperand += value;
        display = firstOperand;
      } else {
        // Building the second operand
        secondOperand += value;
        display = secondOperand;
      }
    });
  }

double scale = 1.0;
void animateButton(){
  setState(() {
    scale = 0.9; // Scale down
  });
  Future.delayed(const Duration(milliseconds: 100), () {
    setState(() {
      scale = 1.0; // Scale back up
    });
  });
}
  //Operator button presses
  void onOperatorPress(String op) {
    setState(() {
      if (firstOperand.isEmpty) return; // ignore if no number yet
      operator = op;
    });
  }

  // Performs calculation
  void onEqualsPress() {
    if (firstOperand.isEmpty || operator.isEmpty || secondOperand.isEmpty) {
      return; // if incomplete expression
    }

    double num1 = double.parse(firstOperand);
    double num2 = double.parse(secondOperand);
    double result = 0;

    switch (operator) {
      case "+":
        result = num1 + num2;
        break;
      case "-":
        result = num1 - num2;
        break;
      case "*":
        result = num1 * num2;
        break;
      case "/":
        if (num2 == 0) {
          setState(() {
            display = "Error";
          });
          return;
        }
        result = num1 / num2;
        break;
    }

    setState(() {
      display = result.toString();
      firstOperand = result.toString();
      secondOperand = "";
      operator = "";
    });
  }

  // Clears everything
  void onClear() {
    setState(() {
      display = "0";
      firstOperand = "";
      secondOperand = "";
      operator = "";
    });
  }

  void toggleSign() {
  setState(() {
    if (operator.isEmpty) {
      if (firstOperand.isEmpty) return;
      if (firstOperand.startsWith("-")) {
        firstOperand = firstOperand.substring(1);
      } else {
        firstOperand = "-$firstOperand";
      }
      display = firstOperand;
    } else {
      if (secondOperand.isEmpty) return;
      if (secondOperand.startsWith("-")) {
        secondOperand = secondOperand.substring(1);
      } else {
        secondOperand = "-$secondOperand";
      }
      display = secondOperand;
    }
  });
}


  // Build calculator button
  Widget buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GestureDetector(
          onTapDown: (_) => animateButton(),
          onTapUp: (_) => animateButton(),
          onTapCancel: () => animateButton(),
          onTap: () {
            if ("0123456789".contains(text)) {
              onNumberPress(text);
            } else if ("+-*/".contains(text)) {
              onOperatorPress(text);
            } else if (text == "=") {
              onEqualsPress();
            } else if (text == "C") {
              onClear();
            }
          },
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 100),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: color ?? buttonColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 24,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, color: textColor),
            onPressed: () {
              setState(() {
                isDark = !isDark;
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Display Area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 48,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          // Button Grid
          Column(
            children: [
              Row(
                children: [
                  buildButton("7"),
                  buildButton("8"),
                  buildButton("9"),
                  buildButton("/", color: Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("4"),
                  buildButton("5"),
                  buildButton("6"),
                  buildButton("*", color: Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("1"),
                  buildButton("2"),
                  buildButton("3"),
                  buildButton("-", color: Colors.orange),
                ],
              ),
              Row(
                children: [
                  buildButton("0"),
                  buildButton("C", color: Colors.red),
                  buildButton("=", color: Colors.green),
                  buildButton("+", color: Colors.orange),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
