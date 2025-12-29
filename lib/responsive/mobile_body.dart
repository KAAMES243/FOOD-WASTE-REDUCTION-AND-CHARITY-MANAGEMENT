import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../constants.dart';
import '../util/my_box.dart';
import '../util/my_tile.dart';
import '../biscuit_page.dart'; // Import BiscuitPage using relative path
import '../consuptionpattern_page.dart'; // Import ConsumptionPatternPage using relative path
import '../message_page.dart';
import '../mobile_body.dart'; // Import MobileBody using relative path
import 'package:slide_to_act/slide_to_act.dart';
import '../food_edu_chat.dart';
import '../feed_back.dart';
import '../inventory_page.dart';

class MobileScaffold extends StatefulWidget {
  const MobileScaffold({Key? key}) : super(key: key);

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: defaultBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.black, // Set app bar background color
        title: Text(
          '       D A S H B O A R D', // Set app bar title text
          style: TextStyle(
            color: Colors.white, // Set text color to white
            fontWeight: FontWeight.bold,
            // Optionally set text style
          ),
        ),
      ),
      drawer: myDrawer,
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            // SizedBox above the rectangles
            SizedBox(height: 20),
            // first 4 boxes in grid
            AspectRatio(
              aspectRatio: 1,
              child: SizedBox(
                width: double.infinity,
                child: GridView.builder(
                  itemCount: 4,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10, // Add main axis spacing
                    crossAxisSpacing: 10, // Add cross axis spacing
                  ),
                  itemBuilder: (context, index) {
                    // For the first box, navigate to ConsumptionPatternPage
                    if (index == 0) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => ConsumptionPatternPage()),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.all(8),
                          child: Lottie.asset('assets/animation/Animation - 1714659539983.json'),
                        ),                      );
                    }
                    // For the second box, navigate to BiscuitPage
                    else if (index == 1) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => BiscuitPage()),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.all(8),
                          child: Lottie.asset('assets/animation/Animation - 1714657294132.json'),
                        ),
                      );
                    }
                    // For the third box, navigate to MobileBody
                    else if (index == 2) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyMobileBody()),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.all(8),
                          child: Lottie.asset(
                            'assets/animation/Animation - 1714670376054.json',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }
                    // For the fourth box, navigate to MyMessage
                    else if (index == 3) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyMessage()),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          padding: EdgeInsets.all(8),
                          child: Lottie.asset(
                            'assets/animation/Animation - 1714677077208.json',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    } else {
                      return MyBox();
                    }
                  },
                ),
              ),
            ),

            // list of previous days
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  // Render "Food.AI" text at index 0
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SlideAction(
                        onSubmit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => FoodEduChatPage()),
                          );
                        },
                        child: ListTile(
                          title: Text(
                            'F O O D . A I',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white, // Set text color to white
                            ),
                            textAlign: TextAlign.center, // Align text to center
                          ),
                          tileColor: Colors.deepPurple, // Set background color
                          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 24), // Adjust content padding
                          shape: RoundedRectangleBorder( // Make the tile more curvy
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    );
                  }
                  if (index == 1) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SlideAction(
                        onSubmit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => FeedbackPage()),
                          );
                        },
                        child: ListTile(
                          title: Text(
                            'I M P A C T',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white, // Set text color to white
                            ),
                            textAlign: TextAlign.center, // Align text to center
                          ),
                          tileColor: Colors.deepPurple, // Set background color
                          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 24), // Adjust content padding
                          shape: RoundedRectangleBorder( // Make the tile more curvy
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    );
                  }
                  if (index == 2) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: SlideAction(
                        onSubmit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => InventoryPage()),
                          );
                        },
                        child: ListTile(
                          title: Text(
                            'I N V E N T O R Y',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.white, // Set text color to white
                            ),
                            textAlign: TextAlign.center, // Align text to center
                          ),
                          tileColor: Colors.deepPurple, // Set background color
                          contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 24), // Adjust content padding
                          shape: RoundedRectangleBorder( // Make the tile more curvy
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    );
                  }
                  // Render MyTile for other items
                  else {
                    return const MyTile();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
