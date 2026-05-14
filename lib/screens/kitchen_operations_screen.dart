import 'package:flutter/material.dart';
import 'live_orders_screen.dart';
import 'schedule_screen.dart';
import 'shelf_life_screen.dart';
class KitchenOperationsScreen extends StatefulWidget {
  const KitchenOperationsScreen({super.key});

  @override
  State<KitchenOperationsScreen> createState() =>
      _KitchenOperationsScreenState();
}

class _KitchenOperationsScreenState
    extends State<KitchenOperationsScreen> {

  int selectedTab = 0;

  final List<String> tabs = [
    'Schedule',
    'Live Orders',
    'Shelf Life Items',
    'Preprepared Items',
    'Leftover',
    'Purchase Confirmation',
    'Current Stock',
  ];

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: const EdgeInsets.all(16),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// TITLE
          const SizedBox(height: 10),

          const Text(
            'Kitchen Operations',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(

            height: 50,

            child: ListView.builder(

              scrollDirection: Axis.horizontal,

              itemCount: tabs.length,

              itemBuilder: (context, index) {

                final isSelected = selectedTab == index;

                return GestureDetector(

                  onTap: () {

                    setState(() {
                      selectedTab = index;
                    });
                  },

                  child: Container(margin: const EdgeInsets.only(right: 12),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),

                    decoration: BoxDecoration(

                      color: isSelected
                          ? const Color(0xFF17162E)
                          : Colors.white,

                      borderRadius: BorderRadius.circular(30),

                      border: Border.all(
                        color: Colors.grey.shade300,
                      ),
                    ),

                    alignment: Alignment.center,

                    child: Text(

                      tabs[index],

                      style: TextStyle(

                        color: isSelected
                            ? Colors.white
                            : Colors.black,

                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),



          Expanded(

            child: IndexedStack(

              index: selectedTab,

              children: const [

                ScheduleScreen(),
                LiveOrdersScreen(),
                ShelfLifeScreen(),

                Center(
                  child: Text('Preprepared Items'),
                ),

                Center(
                  child: Text('Leftover'),
                ),


                Center(
                  child: Text('Purchase Confirmation'),
                ),

                Center(
                  child: Text('Current Stock'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}