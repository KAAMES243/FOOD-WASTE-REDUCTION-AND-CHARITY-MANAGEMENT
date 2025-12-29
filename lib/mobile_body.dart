import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class MyMobileBody extends StatefulWidget {
  const MyMobileBody({Key? key}) : super(key: key);

  @override
  _MyMobileBodyState createState() => _MyMobileBodyState();
}

class _MyMobileBodyState extends State<MyMobileBody> {
  List<String> _charities = [
    'Bhumi',
    'Vivekananda Charitable Trust',
    'DEAN Foundation',
    'Help centre',
    'Hope for the Hopeless International',
    'Sri ramachandra charitable trust',
    'Ability Foundation',
    'Child Care Foundation',
    'Thayagam Old Age Home',
    'Vasantham charitable Trust'
  ];
  List<String> _searchResults = [];

  void _searchCharity(String query) {
    setState(() {
      _searchResults.clear();
      if (query.isNotEmpty) {
        _charities.forEach((charity) {
          if (charity.toLowerCase().contains(query.toLowerCase())) {
            _searchResults.add(charity);
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          '           C H A R I T Y',
          style: TextStyle(color: Colors.white), // Set text color to white
        ),
        backgroundColor: Colors.black, // Set appbar color to black
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Youtube video with Lottie animation
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Lottie.asset(
                  'assets/animation/Animation - 1714668534040.json',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Charity',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
                onChanged: _searchCharity,
              ),
            ),
            // List of search results or charities
            Expanded(
              child: _searchResults.isNotEmpty
                  ? ListView.builder(
                itemCount: _searchResults.length,
                itemBuilder: (context, index) {
                  return _buildCharityTile(_searchResults[index]);
                },
              )
                  : ListView.builder(
                itemCount: _charities.length,
                itemBuilder: (context, index) {
                  return _buildCharityTile(_charities[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCharityTile(String charity) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 3,
            offset: Offset(0, 2), // changes position of shadow
          ),
        ],
      ),
      margin: EdgeInsets.symmetric(vertical: 7.0),
      child: ListTile(
        title: Container(
          height: 70, // Adjust the height as needed
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 30.0), // Additional padding vertically
              hintText: charity,
              border: InputBorder.none,
              isDense: true, // Reduce vertical padding
            ),
            textAlignVertical: TextAlignVertical.center,
            style: TextStyle(
              fontFamily: 'FontMain',
              fontWeight: FontWeight.bold,
            ),
            readOnly: true,
          ),
        ),
        // Add onTap functionality if needed
        trailing: IconButton(
          icon: Icon(Icons.verified_user_rounded),
          onPressed: () {
            _showDonationDialog(charity);
          },
        ),
      ),
    );
  }

  void _showDonationDialog(String charity) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String name = '';
        int foodQty = 0;
        String foodQuality = '';
        return AlertDialog(
          title: Text('Donate to $charity'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'Name'),
                  onChanged: (value) {
                    name = value;
                  },
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'Food Quantity'),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    foodQty = int.tryParse(value) ?? 0;
                  },
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'Phone No'),
                  onChanged: (value) {
                    foodQuality = value;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Send request logic goes here
                print('Sending donation request to $charity');
                Navigator.of(context).pop();
                _showSuccessDialog();
              },
              child: Text('Send Request'),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Request Successful'),
          content: Text('Your donation request has been successfully sent.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
