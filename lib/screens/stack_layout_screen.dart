import 'package:flutter/material.dart';

class StackLayoutScreen extends StatelessWidget {
  const StackLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
        body: SafeArea(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 400,
                  width: 400,
                  color: Colors.amber,
                  child: const Text('I am First Container'),
                ),
                Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      height: 100,
                      width: 100,
                      color: Colors.green,
                      child: const Text('I am the second Container'),
                    )
                ),
                Positioned(
                    bottom: -25,
                    right: 150,
                    child: Container(
                      height: 100,
                      width: 100,
                      color: Colors.red,
                      child: const Text('I am the third Container'),
                    )
                ),
              ],
            ),
        ),
        );
    }
}