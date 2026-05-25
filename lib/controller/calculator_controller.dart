import 'package:get/get.dart';

class CalculatorController extends GetxController {
  var display = '0'.obs;
  var expression = ''.obs;
  var previousValue = ''.obs;
  var currentOperation = ''.obs;
  var isNewNumber = true.obs;

  void inputNumber(String number) {
    if (isNewNumber.value) {
      display.value = number;
      isNewNumber.value = false;
    } else {
      if (display.value.length < 15) {
        display.value += number;
      }
    }
    updateExpression();
  }

  void setOperation(String operation) {
    if (currentOperation.value.isNotEmpty && !isNewNumber.value) {
      calculate();
    }
    previousValue.value = display.value;
    currentOperation.value = operation;
    isNewNumber.value = true;
    expression.value = '${previousValue.value} $operation';
  }

  void calculate() {
    if (previousValue.value.isEmpty || currentOperation.value.isEmpty) return;

    double? num1 = double.tryParse(previousValue.value);
    double? num2 = double.tryParse(display.value);

    if (num1 == null || num2 == null) return;

    double result = 0;

    switch (currentOperation.value) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      case '/':
        if (num2 != 0) {
          result = num1 / num2;
        } else {
          display.value = 'Error';
          expression.value = '';
          clearAll();
          return;
        }
        break;
    }
    String resultStr;
    if (result == result.roundToDouble()) {
      resultStr = result.toInt().toString();
    } else {
      resultStr = result.toStringAsFixed(8);
    }
    expression.value =
        '${previousValue.value} ${currentOperation.value} ${display.value} =';
    display.value = resultStr;

    previousValue.value = '';
    currentOperation.value = '';
    isNewNumber.value = true;
  }

  void clearAll() {
    display.value = '0';
    expression.value = '';
    previousValue.value = '';
    currentOperation.value = '';
    isNewNumber.value = true;
  }

  void updateExpression() {
    if (currentOperation.value.isNotEmpty) {
      expression.value =
          '${previousValue.value} ${currentOperation.value} ${display.value}';
    } else if (previousValue.value.isNotEmpty) {
      expression.value = previousValue.value;
    } else {
      expression.value = '';
    }
  }
}
