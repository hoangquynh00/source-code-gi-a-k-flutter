import 'package:flutter/material.dart';

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  final hCtrl = TextEditingController();
  final wCtrl = TextEditingController();

  String result = "";

  void calc() {
    final h = double.tryParse(hCtrl.text.replaceAll(',', '.').trim());
    final w = double.tryParse(wCtrl.text.replaceAll(',', '.').trim());
    if (h == null || w == null || h <= 0 || w <= 0) {
      setState(() => result = "Vui lòng nhập đúng chiều cao và cân nặng.");
      return;
    }
    final bmi = w / (h * h);
    String type;
    if (bmi < 18.5) {
      type = "Gầy";
    } else if (bmi < 25) {
      type = "Bình thường";
    } else if (bmi < 30) {
      type = "Thừa cân";
    } else {
      type = "Béo phì";
    }
    setState(() => result = "BMI: ${bmi.toStringAsFixed(2)} ($type)");
  }

  @override
  void dispose() {
    hCtrl.dispose();
    wCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF9ED8E8),
      body: Center(
        child: Container(
          width: 420,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFBFEAF5),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2F8EA8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "Tính chỉ số BMI",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Chiều cao (m)",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: hCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: "Ví dụ: 1.70",
                  prefixIcon: const Icon(Icons.height),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Cân nặng (kg)",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: wCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: "Ví dụ: 60",
                  prefixIcon: const Icon(Icons.fitness_center),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: calc,
                icon: const Icon(Icons.calculate),
                label: const Text("Tính BMI"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEDE7F6),
                  foregroundColor: const Color(0xFF4A148C),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              if (result.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
