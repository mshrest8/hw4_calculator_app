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
      title: 'Calculator App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorHomePage(),
    );
  }
}

class CalculatorHomePage extends StatefulWidget {
  const CalculatorHomePage({super.key});

  @override
  State<CalculatorHomePage> createState() => _CalculatorHomePageState();
}

class _CalculatorHomePageState extends State<CalculatorHomePage> {
  String display = '0';
  String expression = '';
  double firstNumber = 0;
  String operation = '';
  bool shouldClearDisplay = false;

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        display = '0';
        expression = '';
        firstNumber = 0;
        operation = '';
        shouldClearDisplay = false;
      } else if (value == '+' || value == '-' || value == '×' || value == '÷') {
        firstNumber = double.tryParse(display) ?? 0;
        operation = value;
        expression = '$display $operation';
        shouldClearDisplay = true;
      } else if (value == '=') {
        double secondNumber = double.tryParse(display) ?? 0;
        double result = 0;

        if (operation == '+') {
          result = firstNumber + secondNumber;
        } else if (operation == '-') {
          result = firstNumber - secondNumber;
        } else if (operation == '×') {
          result = firstNumber * secondNumber;
        } else if (operation == '÷') {
          if (secondNumber != 0) {
            result = firstNumber / secondNumber;
          } else {
            expression = '$firstNumber $operation $secondNumber';
            display = 'Error';
            return;
          }
        }

        expression = '$firstNumber $operation $secondNumber =';

        display = result % 1 == 0
            ? result.toInt().toString()
            : result.toString();

        operation = '';
        shouldClearDisplay = true;
      } else {
        if (display == '0' || shouldClearDisplay) {
          display = value;
          shouldClearDisplay = false;
        } else {
          if (value == '.' && display.contains('.')) return;
          display += value;
        }

        if (operation.isNotEmpty) {
          expression = '$firstNumber $operation $display';
        } else {
          expression = display;
        }
      }
    });
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () => buttonPressed(text),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> buttons) {
    return Row(
      children: buttons.map((button) => buildButton(button)).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HW4 - Calculator App'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    expression,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    display,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Divider(),
          buildButtonRow(['7', '8', '9', '÷']),
          buildButtonRow(['4', '5', '6', '×']),
          buildButtonRow(['1', '2', '3', '-']),
          buildButtonRow(['0', '.', 'C', '+']),
          buildButtonRow(['=']),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}