import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x/controller/calculator_controller.dart';
import 'package:get_x/widgets/buttons/elevated.dart';

class Screen extends StatelessWidget {
  Screen({super.key});
  final CalculatorController calculatorController = Get.put(
    CalculatorController(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE0E0E0),
      appBar: AppBar(
        title: Text(
          "Calculator App",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
        backgroundColor: Color(0xFFF0F0F0),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 160),
              Obx(
                () => Text(
                  calculatorController.expression.value.isEmpty
                      ? ' '
                      : calculatorController.expression.value,
                  style:TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent.shade700,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              Obx(
                () => Text(
                  calculatorController.display.value,
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              SizedBox(height: 90),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 15,
                children: [
                  Elevated(
                    text: "7",
                    onPressed: () => calculatorController.inputNumber('7'),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "8",
                    onPressed: () => calculatorController.inputNumber("8"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "9",
                    onPressed: () => calculatorController.inputNumber("9"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "+",
                    onPressed: () => calculatorController.setOperation("+"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.blue.shade900,
                    front: Colors.blue.shade900,
                    size: 40,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 15,
                children: [
                  Elevated(
                    text: "4",
                    onPressed: () => calculatorController.inputNumber("4"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "5",
                    onPressed: () => calculatorController.inputNumber("5"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "6",
                    onPressed: () => calculatorController.inputNumber("6"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "-",
                    onPressed: () => calculatorController.setOperation("-"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.blue.shade900,
                    front: Colors.blue.shade900,
                    size: 40,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 15,
                children: [
                  Elevated(
                    text: "1",
                    onPressed: () => calculatorController.inputNumber("1"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "2",
                    onPressed: () => calculatorController.inputNumber("2"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "3",
                    onPressed: () => calculatorController.inputNumber("3"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "*",
                    onPressed: () => calculatorController.setOperation("*"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.blue.shade900,
                    front: Colors.blue.shade900,
                    size: 40,
                  ),
                ],
              ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 15,
                children: [
                  Elevated(
                    text: "0",
                    onPressed: () => calculatorController.inputNumber("0"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.black,
                    front: Colors.black,
                    size: 40,
                  ),
                  Elevated(
                    text: "/",
                    onPressed: () => calculatorController.setOperation("/"),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.blue.shade900,
                    front: Colors.blue.shade900,
                    size: 40,
                  ),
                  Elevated(
                    text: "c",
                    onPressed: () => calculatorController.clearAll(),
                    bacgroundcolor: Colors.white,
                    foreground: Colors.blue.shade900,
                    front: Colors.blue.shade900,
                    size: 40,
                  ),
                  Elevated(
                    text: "=",
                    onPressed: () => calculatorController.calculate(),
                    bacgroundcolor: Colors.blue.shade900,
                    foreground: Colors.white,
                    front: Colors.white,
                    size: 40,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
