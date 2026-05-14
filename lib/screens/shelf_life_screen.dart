import 'package:flutter/material.dart';

class ShelfLifeScreen extends StatelessWidget {
  const ShelfLifeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final items = [

      {
        'itemId': 'IN01',
        'itemName': 'Tomato',
        'itemType': 'Vegetables',
        'preservation': 'Refrigerator',
        'location': 'Location 1',
        'quantity': '8 kg',
        'days': '2 Days',
        'available': '2 kg',
      },

      {
        'itemId': 'IN01',
        'itemName': 'Cheese',
        'itemType': 'Dairy',
        'preservation': 'Deep Freeze',
        'location': 'Location 2',
        'quantity': '5 kg',
        'days': '3 Days',
        'available': '3 kg',
      },

      {
        'itemId': 'IN01',
        'itemName': 'Rice',
        'itemType': 'Grocery',
        'preservation': 'Dry',
        'location': 'Location 1',
        'quantity': '20 kg',
        'days': '5 Days',
        'available': '5 kg',
      },

      {
        'itemId': 'IN01',
        'itemName': 'Tomato',
        'itemType': 'Vegetables',
        'preservation': 'Refrigerator',
        'location': 'Location 2',
        'quantity': '8 kg',
        'days': '6 Days',
        'available': '7 kg',
      },

      {
        'itemId': 'IN01',
        'itemName': 'Tomato',
        'itemType': 'Vegetables',
        'preservation': 'Refrigerator',
        'location': 'Location 1',
        'quantity': '8 kg',
        'days': '2 Days',
        'available': '4 kg',
      },
    ];

    return SingleChildScrollView(

      scrollDirection: Axis.horizontal,

      child: SizedBox(

        width: 1280,

        child: Column(

          children: [
            Container(

              height: 60,

              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
              ),

              child: Row(

                children: [

                  _header('Item ID', 80),

                  _header('Item Name', 120),

                  _header('Item Type', 120),

                  _header('Preservation', 150),

                  _header('Location', 120),

                  _header('Quantity', 110),

                  _header('Shelf Life', 110),

                  _header('Available', 100),

                  _header('Action', 320),
                ],
              ),
            ),
            ...items.map(

                  (item) => Container(

                height: 72,

                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.grey.shade200,
                    ),
                  ),
                ),

                child: Row(

                  children: [

                    _cell(item['itemId']!, 80),

                    _cell(item['itemName']!, 120),

                    _cell(item['itemType']!, 120),

                    _cell(item['preservation']!, 150),

                    _cell(item['location']!, 120),

                    _cell(item['quantity']!, 110),

                    _daysCell(item['days']!, 110),

                    _cell(item['available']!, 100),

                    SizedBox(

                      width: 320,

                      child: Row(

                        children: [

                          /// DISCOUNT
                          Expanded(

                            child: Container(

                              height: 36,

                              alignment: Alignment.center,

                              decoration: BoxDecoration(

                                color: Colors.black,

                                borderRadius: BorderRadius.circular(6),
                              ),

                              child: const Text(
                                'Set Discount Offer',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),
                          Expanded(

                            child: Container(

                              height: 36,

                              alignment: Alignment.center,

                              decoration: BoxDecoration(

                                border: Border.all(
                                  color: Colors.grey.shade400,
                                ),

                                borderRadius: BorderRadius.circular(6),
                              ),

                              child: const Text(
                                'Remove From Watchlist',
                                style: TextStyle(
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _header(String text, double width) {

    return SizedBox(

      width: width,

      child: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 8),

        child: Text(

          text,

          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _cell(String text, double width) {

    return SizedBox(

      width: width,

      child: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 8),

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
          ),
        ),
      ),
    );
  }
  Widget _daysCell(String text, double width) {

    return SizedBox(

      width: width,

      child: Padding(

        padding: const EdgeInsets.symmetric(horizontal: 8),

        child: Text(

          text,

          style: const TextStyle(
            color: Colors.red,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}