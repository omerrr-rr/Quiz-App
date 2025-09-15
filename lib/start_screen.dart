import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(Function() this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/quiz-logo.png', width: 300),
          SizedBox(height: 80),
          Text(
            'Learn Flutter with Omer :)',
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
          SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {
              startQuiz();
            },
            style: ElevatedButton.styleFrom(foregroundColor: Colors.black),
            icon: Icon(Icons.arrow_right_alt),
            label: Text('Start Now!', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
