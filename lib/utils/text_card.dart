import 'package:flutter/material.dart';

Widget textCard(
  String lbltext,
  String hinttext,
  TextEditingController controller,
  Function()? onTap,
  bool isReadonly,
  Color color,
  IconData? icon,
) {
  return Card(
    elevation: 1,
    shadowColor: color,
    // surfaceTintColor: Colors.amber,
    child: Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lbltext, style: TextStyle(fontSize: 14)),
          TextFormField(
            controller: controller,
            readOnly: isReadonly,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: color),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: color, width: 2.0),
              ),
              hintText: hinttext,
              hintStyle: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
                fontWeight: FontWeight.normal,
              ),
              icon: Icon(icon, color: color),
            ),
             style: TextStyle(fontSize: 14),
            validator: (value) =>
                value!.isEmpty ? 'This field cannot be empty' : null,
            // style: Theme.of(context).textTheme.labelLarge,
            onTap: onTap,
          ),
        ],
      ),
    ),
  );
}
