import 'package:flutter/material.dart';

class LiveOrdersScreen extends StatefulWidget {
  const LiveOrdersScreen({super.key});

  @override
  State<LiveOrdersScreen> createState() => _LiveOrdersScreenState();
}

class _LiveOrdersScreenState extends State<LiveOrdersScreen> {

  int selectedTopTab = 0;

  int selectedMenuTab = 1;

  final List<String> topTabs = [
    'Runing Orders',
    'Ala Carte Menu',
  ];

  final List<String> menuTabs = [
    'Prepare',
    'Available',
    'Required',
  ];

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(

      child: Padding(

        padding: const EdgeInsets.all(12),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Row(

              children: List.generate(

                topTabs.length,

                    (index) {

                  final isSelected = selectedTopTab == index;

                  return GestureDetector(

                    onTap: () {

                      setState(() {

                        selectedTopTab = index;

                      });
                    },

                    child: Container(

                      margin: const EdgeInsets.only(right: 30),

                      padding: const EdgeInsets.only(bottom: 8),

                      decoration: BoxDecoration(

                        border: Border(

                          bottom: BorderSide(

                            color: isSelected
                                ? Colors.black
                                : Colors.transparent,

                            width: 2,
                          ),
                        ),
                      ),

                      child: Text(

                        topTabs[index],

                        style: TextStyle(

                          fontSize: 15,

                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            _orderCard(),

            const SizedBox(height: 20),

            _smallOrderCard(),

            const SizedBox(height: 12),

            _smallOrderCard(),

            const SizedBox(height: 20),
            const Text(

              'Breakfast Menu & Quantity',

              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),
            Row(

              children: List.generate(

                menuTabs.length,

                    (index) {

                  final isSelected = selectedMenuTab == index;

                  return GestureDetector(

                    onTap: () {

                      setState(() {

                        selectedMenuTab = index;

                      });
                    },

                    child: Container(

                      margin: const EdgeInsets.only(right: 16),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 12,
                      ),

                      decoration: BoxDecoration(

                        color: isSelected
                            ? const Color(0xFF17162E)
                            : Colors.white,

                        borderRadius: BorderRadius.circular(30),
                      ),

                      child: Text(

                        menuTabs[index],

                        style: TextStyle(

                          color: isSelected
                              ? Colors.white
                              : Colors.black,

                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            if (selectedMenuTab == 0)
              _prepareSection(),

            if (selectedMenuTab == 1)
              _availableSection(),

            if (selectedMenuTab == 2)
              _requiredSection(),
          ],
        ),
      ),
    );
  }

  Widget _orderCard() {

    return Container(

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(

        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(

        children: [
          Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              _topInfo('Order Id', '10098'),

              _topInfo('Room', 'A-101'),

              _topInfo('Order Status', 'Preparing'),

              _topInfo('Timer', '29:38'),
            ],
          ),

          const SizedBox(height: 20),
          Row(

            children: const [

              Expanded(
                child: Text(
                  'Item Name',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Quantity',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Assigned',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Status',
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          _itemRow(
            assigned: 'Rahul K.',
          ),

          const Divider(height: 30),

          _itemRow(
            assigned: 'Rahul K.',
          ),

          const Divider(height: 30),

          _itemRow(
            assigned: 'Assign',
            isAssign: true,
          ),

          const SizedBox(height: 20),
          Row(

            children: [

              OutlinedButton(

                onPressed: () {},

                child: const Text(
                  'Cancel Order',
                ),
              ),

              const Spacer(),

              OutlinedButton(

                onPressed: () {},

                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                ),

                child: const Text(
                  'Cancel All',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallOrderCard() {

    return Container(

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(

        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(

        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [

          _topInfo('Order Id', '10098'),

          _topInfo('Room', 'A-101'),

          _topInfo('Order Status', 'Preparing'),

          _topInfo('Timer', '29:38'),
        ],
      ),
    );
  }

  Widget _topInfo(String title, String value) {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _itemRow({
    required String assigned,
    bool isAssign = false,
  }) {

    return Row(

      children: [

        const Expanded(

          child: Text(
            'Butter\nChicken',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),

        const Expanded(

          child: Text(
            '2 × 500g',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),

        Expanded(

          child: Text(

            assigned,

            style: TextStyle(

              color: isAssign
                  ? Colors.green
                  : Colors.black,

              decoration: isAssign
                  ? TextDecoration.underline
                  : null,

              fontWeight: FontWeight.w500,

              fontSize: 16,
            ),
          ),
        ),

        const Expanded(

          child: Text(
            'Prepared',
            style: TextStyle(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
  Widget _availableSection() {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(

        children: [

          Row(

            children: const [

              Expanded(
                child: Text(
                  'Item Name',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Available\nQuantity',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Updated by',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 30),

          _availableRow('Beef Steak', '100kg', 'Rahul K.'),

          const SizedBox(height: 16),

          _availableRow('Paneer Tikka', '--', 'Salman'),

          const SizedBox(height: 16),

          _availableRow('Beef Steak', '100kg', '--'),

          const SizedBox(height: 16),

          _availableRow('Paneer Tikka', '50kg', 'Salman'),

          const SizedBox(height: 24),

          Align(

            alignment: Alignment.centerLeft,

            child: OutlinedButton(

              onPressed: () {},

              child: const Text(
                'Edit',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _availableRow(
      String item,
      String qty,
      String updatedBy,
      ) {

    return Row(

      children: [

        Expanded(
          child: Text(
            item,
            style: const TextStyle(fontSize: 16),
          ),
        ),

        Expanded(
          child: Text(
            qty,
            style: const TextStyle(fontSize: 16),
          ),
        ),

        Expanded(
          child: Text(
            updatedBy,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
  Widget _requiredSection() {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(

        children: [

          Row(

            children: const [

              Expanded(
                child: Text(
                  'Item Name',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Required\nQuantity',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),

              Expanded(
                child: Text(
                  'Updated by',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 30),

          _requiredRow('Beef Steak', 'kg', 'Rahul K.'),

          const SizedBox(height: 16),

          _requiredRow('Paneer Tikka', 'Pieces', 'Salman'),

          const SizedBox(height: 16),

          _requiredRow('Beef Steak', 'kg', '--'),

          const SizedBox(height: 16),

          _requiredRow('Paneer Tikka', 'Pieces', 'Salman'),

          const SizedBox(height: 24),

          Align(

            alignment: Alignment.centerRight,

            child: ElevatedButton(

              onPressed: () {},

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17162E),
              ),

              child: const Text(
                'Save',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _requiredRow(
      String item,
      String unit,
      String updatedBy,
      ) {

    return Row(

      children: [

        Expanded(
          child: Text(
            item,
            style: const TextStyle(fontSize: 16),
          ),
        ),

        // Expanded(
        //
        //   child: Container(
        //
        //     height: 40,
        //
        //     padding: const EdgeInsets.symmetric(horizontal: 12),
        //
        //     decoration: BoxDecoration(
        //
        //       border: Border.all(
        //         color: Colors.black,
        //       ),
        //
        //       borderRadius: BorderRadius.circular(4),
        //     ),
        //
        //     child: Row(
        //
        //       children: [
        //
        //         const Expanded(
        //           child: Text('50'),
        //         ),
        //
        //         Text(unit),
        //       ],
        //     ),
        //   ),
        // ),


        Expanded(

          child: SizedBox(

            height: 45,

            child: TextField(

              decoration: InputDecoration(

                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),

                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(4),

                  borderSide: const BorderSide(
                    color: Colors.black,
                  ),
                ),

                enabledBorder: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(4),

                  borderSide: const BorderSide(
                    color: Colors.black,
                  ),
                ),

                focusedBorder: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(4),

                  borderSide: const BorderSide(
                    color: Colors.black,
                    width: 1.5,
                  ),
                ),

                suffixText: unit,

                suffixStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),

              keyboardType: TextInputType.number,
            ),
          ),
        ),


        const SizedBox(width: 20),

        Expanded(
          child: Text(
            updatedBy,
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _prepareSection() {

    return Container(

      height: 220,

      alignment: Alignment.center,

      decoration: BoxDecoration(

        border: Border.all(
          color: Colors.grey.shade300,
        ),

        borderRadius: BorderRadius.circular(14),
      ),

      child: const Text(

        'Prepare Screen',

        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}