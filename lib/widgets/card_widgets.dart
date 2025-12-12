import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final String firstName;
  final String? lastName;
  final String city;
  const CardWidget({super.key, required this.firstName, this.lastName, required this.city});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: Card(
        color: Colors.amber,
        elevation: 8,
        margin: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
            Text("Name: $firstName ${lastName ?? ""} \ncity: $city"),
            ],),
      ),
    );
  }
}
