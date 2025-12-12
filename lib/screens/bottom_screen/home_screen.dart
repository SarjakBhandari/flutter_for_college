import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    //controller
    final TextEditingController textEditingController1 = TextEditingController(text: "1");
    final TextEditingController textEditingController2 = TextEditingController(text: "2");

    // global key for form state
    final _formKey = GlobalKey<FormState>();
    double result = 0;
    return SizedBox.expand(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child:
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: textEditingController1,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Enter first no",
                    hintText: "e.g 2",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value){
                    if (value == null || value.isEmpty) {
                      return "Please enter first no";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: textEditingController2,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter second no",
                    hintText: "e.g 2",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return "Please enter second no";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          double first=double.parse(textEditingController1.text);
                          double second=double.parse(textEditingController2.text);

                          result = first + second;
                        });}
                    },
                    child: const Text("SUM"),
                  ),
                ),
                Text("Result= $result"),
                const SizedBox(height: 8),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
