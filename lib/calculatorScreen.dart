import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  double result = 0;
  String expression = '';

  double get firstValue =>
      double.tryParse(firstController.text.replaceAll(',', '.').trim()) ?? 0;

  double get secondValue =>
      double.tryParse(secondController.text.replaceAll(',', '.').trim()) ?? 0;

  String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  void _calculate(String symbol) {
    double a = firstValue;
    double b = secondValue;
    double calcResult = 0;

    switch (symbol) {
      case '+':
        calcResult = a + b;
        break;
      case '-':
        calcResult = a - b;
        break;
      case '×':
        calcResult = a * b;
        break;
      case '÷':
        calcResult = b == 0 ? 0 : a / b;
        break;
    }

    setState(() {
      result = calcResult;
      expression = '${_formatNumber(a)} $symbol ${_formatNumber(b)} =';
    });
  }

  void resetCalculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
      expression = '';
    });
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  Widget _buildOperationButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: SizedBox(
        height: 58,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: EdgeInsets.zero,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color accentColor = Color(0xFF5B5CE6);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Мини-калькулятор',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 12),
            TextField(
              controller: firstController,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              style: TextStyle(fontSize: 18),
              decoration: InputDecoration(
                labelText: 'Первое число',
                labelStyle: TextStyle(color: accentColor),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: accentColor, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: secondController,
              keyboardType: TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
              style: TextStyle(fontSize: 18),
              decoration: InputDecoration(
                labelText: 'Второе число',
                labelStyle: TextStyle(color: accentColor),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade400),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: accentColor, width: 2),
                ),
              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                _buildOperationButton(
                  label: '+',
                  color: Color(0xFF4CAF50),
                  onPressed: () => _calculate('+'),
                ),
                SizedBox(width: 12),
                _buildOperationButton(
                  label: '-',
                  color: Color(0xFFE5533D),
                  onPressed: () => _calculate('-'),
                ),
                SizedBox(width: 12),
                _buildOperationButton(
                  label: '×',
                  color: Color(0xFF4285F4),
                  onPressed: () => _calculate('×'),
                ),
                SizedBox(width: 12),
                _buildOperationButton(
                  label: '÷',
                  color: Color(0xFFF39C12),
                  onPressed: () => _calculate('÷'),
                ),
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: resetCalculator,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade600,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(Icons.refresh),
                label: Text(
                  'Сброс',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: accentColor.withValues(alpha: 0.35),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  if (expression.isNotEmpty) ...[
                    Text(
                      expression,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6),
                  ],
                  Text(
                    'Результат: ${_formatNumber(result)}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: accentColor,
                    ),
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