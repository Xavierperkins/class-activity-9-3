import 'package:flutter/material.dart';

class BinarySquare extends StatelessWidget {
  final bool value;

  const BinarySquare({super.key, required this.value});

  //to call: BinarySquare(value: bool);

  //function to return text for the value of value
  String valueToString() {
    if (this.value) return "1";

    return "0";
  }

  @override
  Widget build(BuildContext context) {
    return new Container(
      height: 50,
      width: 50,
      color: const Color(0x000000FF),
      child: new Center(
        child: new Text(
          valueToString(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: const Color(0xFFFFFFFF),
          ),
        ),
      ),
    );
  }
}

class ButtonRow extends StatelessWidget {
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const ButtonRow({
    super.key,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return new Container(
      padding: const EdgeInsets.all(16.0),
      child: new Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          new ElevatedButton(
            onPressed: this.onIncrement,
            child: const Text("Increment"),
          ),
          new ElevatedButton(
            onPressed: this.onDecrement,
            child: const Text("Decrement"),
          ),
        ],
      ),
    );
  }
}
