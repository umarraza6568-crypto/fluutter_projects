import 'package:flutter/material.dart';

class DropdowndComponent extends StatelessWidget {
  const DropdowndComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        label: Text("B+"),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30)
        )
      ),
      items: [
        DropdownMenuItem(child: Text("B+")),
        DropdownMenuItem(child: Text("B")),
        DropdownMenuItem(child: Text("A+")),
        DropdownMenuItem(child: Text("A")),
        DropdownMenuItem(child: Text("AB+")),
        DropdownMenuItem(child: Text("O+")),
        DropdownMenuItem(child: Text("O-")),
        DropdownMenuItem(child: Text("A-")),
        DropdownMenuItem(child: Text("B-")),
        DropdownMenuItem(child: Text("Ab-")),
      ],
      onChanged: (value) {},
    );
  }
}
