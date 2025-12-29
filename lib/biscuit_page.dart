import 'dart:async';
import 'package:flutter/material.dart';

class BiscuitPage extends StatefulWidget {
  @override
  _BiscuitPageState createState() => _BiscuitPageState();
}

class _BiscuitPageState extends State<BiscuitPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          '   E X P I R O   T R A C K',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 60),

          BiscuitItem(name: 'APPLE', timerSeconds: 15),
          BiscuitItem(name: 'SPINACH', timerSeconds: 100000),
          BiscuitItem(name: 'POTATO CHIPS', timerSeconds: 1500000),
          BiscuitItem(name: 'BACON', timerSeconds: 1000),
          BiscuitItem(name: 'FROZEN DINNERS', timerSeconds: 2500),
          BiscuitItem(name: 'ALMONDS', timerSeconds: 2500),
          BiscuitItem(name: 'OLIVE OIL', timerSeconds: 2500),
          BiscuitItem(name: 'FRENCH FRIES', timerSeconds: 2500),
        ],
      ),
    );
  }
}

class BiscuitItem extends StatefulWidget {
  final String name;
  final int timerSeconds;

  const BiscuitItem({Key? key, required this.name, required this.timerSeconds})
      : super(key: key);

  @override
  _BiscuitItemState createState() => _BiscuitItemState();
}

class _BiscuitItemState extends State<BiscuitItem> {
  late bool expired;
  late int remainingSeconds;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    expired = false;
    remainingSeconds = widget.timerSeconds;

    // Start the timer if timerSeconds is not null
    if (widget.timerSeconds != null) {
      timer = Timer.periodic(Duration(seconds: 1), (Timer t) {
        setState(() {
          if (remainingSeconds < 1) {
            // If timer reaches 0, mark as expired
            expired = true;
            timer.cancel(); // Cancel the timer
            _showExpiredDialog(); // Show expired product dialog
          } else {
            remainingSeconds--;
          }
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        widget.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontFamily: 'FontMain', // Set font family

        ),
      ),
      trailing: expired
          ? Text(
        'Expired',
        style: TextStyle(
          color: Colors.red,
          fontFamily: 'FontMain', // Set font family
          fontWeight: FontWeight.bold, // Make the trailing text bold

        ),
      )
          : Text(
        'Timer: $remainingSeconds sec',
        style: TextStyle(
          color: Colors.green,
          fontFamily: 'FontMain', // Set font family
          fontWeight: FontWeight.bold, // Make the trailing text bold

        ),
      ),
    );
  }

  void _showExpiredDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Expired Product"),
          content: Text("The ${widget.name} has expired!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    timer.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }
}
