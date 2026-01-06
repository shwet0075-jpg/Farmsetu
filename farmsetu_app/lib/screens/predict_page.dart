import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'prediction_screen.dart'; // ← Make sure this file exists

class PredictPage extends StatefulWidget {
  const PredictPage({super.key});

  @override
  State<PredictPage> createState() => _PredictPageState();
}

class _PredictPageState extends State<PredictPage> {
  final TextEditingController _cropController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _seasonController = TextEditingController();
  final TextEditingController _rainfallController = TextEditingController();

  bool isLoading = false;

  Future<void> getPrediction() async {
    const String apiUrl = "http://192.168.1.8:5000/predict"; // 👈 Flask API URL
    final url = Uri.parse(apiUrl);

    final body = jsonEncode({
      "Crop": _cropController.text.trim(),
      "State": _stateController.text.trim(),
      "Season": _seasonController.text.trim(),
      "Annual_Rainfall":
          double.tryParse(_rainfallController.text.trim()) ?? 0.0,
    });

    setState(() => isLoading = true);

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // ✅ Safely convert dynamic values to double and round them
        final fertilizerValue = double.parse(
                data["Predicted_Fertilizer"].toString())
            .toStringAsFixed(2);
        final pesticideValue = double.parse(
                data["Predicted_Pesticide"].toString())
            .toStringAsFixed(2);

        // ✅ Navigate to result screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PredictionScreen(
              fertilizer: fertilizerValue,
              pesticide: pesticideValue,
            ),
          ),
        );
      } else {
        _showError("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      _showError("⚠️ Connection Error");
    }

    setState(() => isLoading = false);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("🌾 FarmSetu Predictor"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF81C784), Color(0xFF388E3C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                _buildHeaderCard(),
                const SizedBox(height: 25),
                _buildInputField(
                    "Crop Name", _cropController, Icons.agriculture),
                const SizedBox(height: 15),
                _buildInputField("State", _stateController, Icons.map),
                const SizedBox(height: 15),
                _buildInputField("Season", _seasonController, Icons.sunny),
                const SizedBox(height: 15),
                _buildInputField(
                  "Annual Rainfall (mm)",
                  _rainfallController,
                  Icons.water_drop,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 25),
                ElevatedButton.icon(
                  icon: const Icon(Icons.analytics, color: Colors.white),
                  label: Text(isLoading ? "Please Wait..." : "Get Prediction"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: isLoading ? null : getPrediction,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Colors.white.withOpacity(0.95),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Icon(Icons.eco, color: Color(0xFF2E7D32), size: 48),
            SizedBox(height: 12),
            Text(
              "AI-Powered Crop Prediction",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
                fontFamily: 'Poppins',
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Enter crop details to predict fertilizer & pesticide usage accurately 🌱",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller,
      IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF2E7D32)),
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
