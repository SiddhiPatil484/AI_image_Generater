import 'package:flutter/material.dart';
import 'result_screen.dart';

class AdInputScreen extends StatefulWidget {
  const AdInputScreen({super.key});

  @override
  State<AdInputScreen> createState() => _AdInputScreenState();
}

class _AdInputScreenState extends State<AdInputScreen> {
  final businessController = TextEditingController();
  final locationController = TextEditingController();
  final productController = TextEditingController();

  Widget _buildTextField({
  required TextEditingController controller,
  required String hint,
  required IconData icon,
}) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(
      prefixIcon: Icon(icon, color: Colors.grey.shade600),
      hintText: hint,
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

Widget _buildGenerateButton(VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6A11CB),
            Color(0xFF2575FC),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: const Text(
        "Generate Ad Banner",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(title: const Text("Generate Ad")),

     body: SingleChildScrollView(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 10),

        const Text(
          "AI Ad Generator",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          "Create stunning product banners instantly",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),

        const SizedBox(height: 24),

        _buildTextField(
          controller: businessController,
          hint: "Business Name",
          icon: Icons.store,
        ),
        const SizedBox(height: 14),

        _buildTextField(
          controller: productController,
          hint: "Product Name",
          icon: Icons.shopping_bag,
        ),
        const SizedBox(height: 14),

        _buildTextField(
          controller: locationController,
          hint: "Location (optional)",
          icon: Icons.location_on,
        ),

        const SizedBox(height: 30),

        _buildGenerateButton(() {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResultScreen(
                business: businessController.text,
                location: locationController.text,
                product: productController.text,
              ),
            ),
          );
        }),
      ],
    ),
  ),
), );
  }
}
