import 'package:flutter/material.dart';

class InventoryPage extends StatelessWidget {
  final List<Map<String, dynamic>> inventoryData = [
    {
      "product_name": "Apples",
      "price": 2.50,
      "expiry_date": "2024-05-10"
    },
    {
      "product_name": "Apples",
      "price": 2.50,
      "expiry_date": "2024-05-10"
    },
    {
      "product_name": "banana",
      "price": 2.50,
      "expiry_date": "2024-05-10"
    },
    {
      "product_name": "orange",
      "price": 2.50,
      "expiry_date": "2024-05-10"
    },
    {
      "product_name": "choclate",
      "price": 2.50,
      "expiry_date": "2024-05-10"
    },
    {
      "product_name": "strawberry cookies",
      "price": 3.99,
      "expiry_date": "2024-06-05"
    },
    {
      "product_name": "frozen Dinners",
      "price": 3.99,
      "expiry_date": "2024-06-05"
    },
    {
      "product_name": "Almonds",
      "price": 3.99,
      "expiry_date": "2024-06-05"
    },
    {
      "product_name": "french Fries",
      "price": 3.99,
      "expiry_date": "2024-06-05"
    },
    {
      "product_name": "oat meals",
      "price": 3.99,
      "expiry_date": "2024-06-05"
    },
    {
      "product_name": "milk bikies",
      "price": 4.99,
      "expiry_date": "2024-05-20"
    },
    {
      "product_name": "Pringles",
      "price": 4.99,
      "expiry_date": "2024-05-20"
    },
    {
      "product_name": "Frozen Dinners",
      "price": 4.99,
      "expiry_date": "2024-05-20"
    },
    {
      "product_name": "Cup noodles",
      "price": 4.99,
      "expiry_date": "2024-05-20"
    },
    {
      "product_name": "Frozen Dinners",
      "price": 4.99,
      "expiry_date": "2024-05-20"
    },
    {
      "product_name": "Potato Chips",
      "price": 1.99,
      "expiry_date": "2024-07-01"
    },
    {
      "product_name": "Axe scent",
      "price": 1.99,
      "expiry_date": "2024-07-01"
    },
    {
      "product_name": "Chocos",
      "price": 1.99,
      "expiry_date": "2024-07-01"
    },
    {
      "product_name": "Wiper",
      "price": 1.99,
      "expiry_date": "2024-07-01"
    },
    {
      "product_name": "Potato Chips",
      "price": 1.99,
      "expiry_date": "2024-07-01"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          '         I N V E N T O R Y ',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: inventoryData.map((item) {
            return Container(
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Product: ${item["product_name"]}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Price: \$${item["price"]}',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Expiry Date: ${item["expiry_date"]}',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: InventoryPage(),
  ));
}
