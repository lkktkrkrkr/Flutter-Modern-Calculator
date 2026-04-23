import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Calculator',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _history = "";
  String _output = "0";
  String _currentNumber = "";
  double num1 = 0;
  double num2 = 0;
  String operand = "";

  String _formatOutput(String number) {
    if (number.contains('.')) {
      return number.replaceAll(RegExp(r"0*$"), "").replaceAll(RegExp(r"\.$"), "");
    }
    return number;
  }

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _history = "";
        _currentNumber = "";
        num1 = 0;
        num2 = 0;
        operand = "";
      } else if (buttonText == "⌫") {
        if (_currentNumber.isNotEmpty) {
          _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
          _output = _currentNumber.isEmpty ? "0" : _currentNumber;
        }
      } else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
        num1 = double.parse(_output);
        operand = buttonText;
        _history = _formatOutput(_output) + " " + operand;
        _currentNumber = "";
      } else if (buttonText == "=") {
        num2 = double.parse(_output);
        
        _history = _history + " " + _formatOutput(_output) + " ="; 

        if (operand == "+") {
          _output = (num1 + num2).toString();
        }
        if (operand == "-") {
          _output = (num1 - num2).toString();
        }
        if (operand == "×") {
          _output = (num1 * num2).toString();
        }
        if (operand == "÷") {
          _output = (num1 / num2).toString();
        }
        
        num1 = 0;
        num2 = 0;
        operand = "";
        
        _output = _formatOutput(_output);
        _currentNumber = _output;

      } else {
        if (_currentNumber == "0" && buttonText != ".") {
          _currentNumber = buttonText;
        } else {
          _currentNumber = _currentNumber + buttonText;
        }
        _output = _currentNumber;
      }
    });
  }

  Widget _buildButton(String text, Color color, Color textColor) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
            padding: EdgeInsets.all(22),
            backgroundColor: color,
          ),
          onPressed: () => _buttonPressed(text),
          child: Text(
            text,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: textColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _history,
                    style: TextStyle(fontSize: 32, color: Colors.grey.shade500),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _output,
                    style: TextStyle(fontSize: 75, fontWeight: FontWeight.w300, color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0, left: 10, right: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    _buildButton("C", Colors.grey.shade800, Colors.redAccent),
                    _buildButton("⌫", Colors.grey.shade800, Colors.greenAccent),
                    _buildButton("%", Colors.grey.shade800, Colors.greenAccent),
                    _buildButton("÷", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("7", Colors.grey.shade900, Colors.white),
                    _buildButton("8", Colors.grey.shade900, Colors.white),
                    _buildButton("9", Colors.grey.shade900, Colors.white),
                    _buildButton("×", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("4", Colors.grey.shade900, Colors.white),
                    _buildButton("5", Colors.grey.shade900, Colors.white),
                    _buildButton("6", Colors.grey.shade900, Colors.white),
                    _buildButton("-", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("1", Colors.grey.shade900, Colors.white),
                    _buildButton("2", Colors.grey.shade900, Colors.white),
                    _buildButton("3", Colors.grey.shade900, Colors.white),
                    _buildButton("+", Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: [
                    _buildButton("0", Colors.grey.shade900, Colors.white),
                    _buildButton(".", Colors.grey.shade900, Colors.white),
                    _buildButton("00", Colors.grey.shade900, Colors.white),
                    _buildButton("=", Colors.orange, Colors.white),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
