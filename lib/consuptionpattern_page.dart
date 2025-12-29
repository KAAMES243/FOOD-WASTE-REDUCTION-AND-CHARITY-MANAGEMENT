import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class ConsumptionPatternPage extends StatefulWidget {
  @override
  _ConsumptionPatternPageState createState() => _ConsumptionPatternPageState();
}

class _ConsumptionPatternPageState extends State<ConsumptionPatternPage> {
  bool _isLoading = true;
  List<String> _products = [];

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 5), () {
      SizedBox(height: 90);

      setState(() {
        _isLoading = false;
        // Add frequently used products
        _products = [

          'After analyzing your inventory for the past 5 months, here are your frequently consumed products:',
          'Apple',
          'Potato Chips',
          'Frozen Dinners',
          'Almonds',
          '*BALANCE PLATE*'
        ];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black, // Set app bar background color
        title: Text(
          'CONSUMPTION PATTERN', // Set app bar title text
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton( // Add leading icon button for back navigation
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: _isLoading
          ? _buildAnalyzingScreen()
          : _buildProductList(),
    );
  }

  Widget _buildAnalyzingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Analyzing the Inventory', style: TextStyle(fontFamily: 'FontMain')), // Set font family
          SizedBox(height: 24),
          _isLoading
              ? CircularProgressIndicator()
              : Column(
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 24),
              FutureBuilder(
                future: _delayedTextDisplay(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator();
                  } else {
                    return Column(
                      children: (snapshot.data as List<Widget>), // Cast to List<Widget>
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<List<Widget>> _delayedTextDisplay() async {
    List<Widget> texts = [];
    for (int i = 0; i < _products.length; i++) {
      await Future.delayed(Duration(seconds: 1));
      texts.add(
        TyperAnimatedTextKit(
          speed: Duration(milliseconds: 100),
          isRepeatingAnimation: false,
          text: [_products[i]],
          textStyle: TextStyle(
            fontFamily: 'FontMain',
          ),
        ),
      ); // Set font family
      if (i < _products.length - 1) {
        setState(() {}); // Force rebuild to update UI after each text is added
      }
    }
    return texts;
  }

  Widget _buildProductList() {
    return ListView.builder(
      itemCount: _products.length,
      itemBuilder: (context, index) {
        final product = _products[index];
        final isBalancePlate = product.contains('BALANCE PLATE');

        return ListTile(
          title: TyperAnimatedTextKit(
            speed: Duration(milliseconds: 100),
            isRepeatingAnimation: false,
            text: [product],
            textStyle: TextStyle(
              fontFamily: 'FontMain',
              fontSize: 18, // Adjust the font size as needed
              color: isBalancePlate ? Colors.green : Colors.black, // Conditional color
            ),
          ),
        );
      },
    );
  }
}
