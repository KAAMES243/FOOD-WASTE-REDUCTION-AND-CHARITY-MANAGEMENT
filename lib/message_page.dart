import 'package:flutter/material.dart';

class MyMessage extends StatelessWidget {
  const MyMessage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.black, // Set app bar background color to black
        title: Text(
          '    N O T I F I C A T I O N',
          style: TextStyle(
            color: Colors.white, // Set text color to white
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 8,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30), // Adjust the border radius as needed
                        child: Container(
                          color: Colors.grey[300],
                          height: 120,
                          child: Row(
                            children: [
                              SizedBox(width: 8),
                              CircleAvatar(
                                backgroundColor: Colors.green,
                                radius: 24,
                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 2),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.all(8),
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Your request has been accepted by Child care foundation',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(30), // Adjust the border radius as needed
                      child: Container(
                        color: Colors.grey[300],
                        height: 120,
                      ),
                  ),
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
