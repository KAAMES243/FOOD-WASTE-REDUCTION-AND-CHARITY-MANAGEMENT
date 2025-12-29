import 'package:flutter/material.dart';

class FoodEduChatPage extends StatelessWidget {
  const FoodEduChatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          '           F O O D . A I',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Center(
        child: Text('This is the Food.AI Chat Page'),
      ),
    );
  }
}
