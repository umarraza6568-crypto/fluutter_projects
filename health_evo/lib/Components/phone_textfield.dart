import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';

class CustomPhoneField extends StatefulWidget {
  final TextEditingController controller;

  const CustomPhoneField({
    super.key,
    required this.controller,
  });

  @override
  State<CustomPhoneField> createState() => _CustomPhoneFieldState();
}

class _CustomPhoneFieldState extends State<CustomPhoneField> {
  String countryCode = "+92"; // default Pakistan
  String flag = "🇵🇰";

  void _openCountryPicker() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          countryCode = "+${country.phoneCode}";
          flag = country.flagEmoji;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          /// COUNTRY SELECT BUTTON
          GestureDetector(
            onTap: _openCountryPicker,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Text(flag, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 5),
                  Text(
                    countryCode,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),

          const SizedBox(width: 10),
          const VerticalDivider(),
          const SizedBox(width: 10),

          /// PHONE INPUT
          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                hintText: "Enter Mobile number",
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}