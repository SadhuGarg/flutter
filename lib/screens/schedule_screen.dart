
import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final screenWidth = MediaQuery.of(context).size.width;

    final times = [
      '6am',
      '7am',
      '8am',
      '9am',
      '10am',
      '11am',
      '12pm',
      '1pm',
      '2pm',
      '3pm',
      '4pm',
      '5pm',
      '6pm',
      '7pm',
      '8pm',
      '9pm',
      '10pm',
    ];

    return SingleChildScrollView(

      child: SingleChildScrollView(

        scrollDirection: Axis.horizontal,

        child: IntrinsicWidth(
          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              _timeHeader(times, screenWidth),
              _currentTime(screenWidth),
              _mealRow(screenWidth),
              _eventRow(screenWidth),
              const SizedBox(height: 30),
              _staffSection(screenWidth),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
  Widget _timeHeader(List<String> times, double screenWidth) {

    return Row(

      children: [

        const SizedBox(width: 70),

        ...times.map(

              (time) => Container(

            width: 65,
            height: 45,

            alignment: Alignment.center,

            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.grey.shade300,
              ),
            ),

            child: Text(
              time,
              style: const TextStyle(
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
  Widget _currentTime(double screenWidth) {

    return Row(

      children: [

        const SizedBox(width: 70),

        Container(

          width: 65,
          height: 55,

          color: const Color(0xFF17162E),

          alignment: Alignment.center,

          child: const Text(
            '06:43\nAM',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
  Widget _mealRow(double screenWidth) {

    return Row(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(

          width: screenWidth * 0.18,
          height: 170,

          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: const [

              Text(
                'Guest\nBuffet',
                style: TextStyle(
                  fontSize: 11,
                ),
              ),

              Spacer(),

              Text(
                'Guest List',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),

        _mealCell(
          screenWidth,
          title: 'Break Fast',
          prepTime: '6:00 AM - 8:30 AM',
          serveTime: '8:30 AM - 11:00 AM',
        ),

        _mealCell(
          screenWidth,
          title: 'Lunch',
          prepTime: '11:00 AM - 12:30 PM',
          serveTime: '12:30 PM - 03:00 PM',
        ),

        _mealCell(
          screenWidth,
          title: 'Dinner',
          prepTime: '05:00 PM - 07:30 PM',
          serveTime: '07:30 PM - 10:00 PM',
        ),
      ],
    );
  }
  Widget _eventRow(double screenWidth) {

    return Row(

      children: [

        Container(

          width: screenWidth * 0.18,
          height: 150,

          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: const [

              Text(
                'Event\nBuffet',
                style: TextStyle(
                  fontSize: 11,
                ),
              ),

              Spacer(),

              Text(
                'Details',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),

        _eventCell(screenWidth, 'N/A'),
        _eventCell(screenWidth, 'Lunch'),
        _eventCell(screenWidth, 'Dinner'),
      ],
    );
  }
  Widget _mealCell(
      double screenWidth, {
        required String title,
        required String prepTime,
        required String serveTime,
      }) {

    return Container(

      width: screenWidth * 0.65,
      height: 170,

      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(

        children: [

          Expanded(

            child: Center(

              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          Expanded(

            child: Row(

              children: [

                Expanded(

                  child: Container(

                    decoration: BoxDecoration(

                      border: Border(

                        top: BorderSide(
                          color: Colors.grey.shade300,
                        ),

                        right: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),
                    ),

                    child: _timeBox(

                      title: 'Preparation Time',

                      time: prepTime,

                      action: 'Menu',
                    ),
                  ),
                ),

                Expanded(

                  child: Container(

                    decoration: BoxDecoration(

                      border: Border(

                        top: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),
                    ),

                    child: _timeBox(

                      title: 'Serve Time',

                      time: serveTime,

                      action: 'Live Counter',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _eventCell(double screenWidth, String title) {

    return Container(

      width: screenWidth * 0.65,
      height: 150,

      padding: const EdgeInsets.symmetric(horizontal: 8),

      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),

          if (title != 'N/A') ...[

            const SizedBox(height: 12),

            Expanded(

              child: Row(

                children: [

                  /// LEFT EVENT
                  Expanded(

                    child: Container(

                      decoration: BoxDecoration(

                        border: Border(

                          top: BorderSide(
                            color: Colors.grey.shade300,
                          ),

                          right: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                        ),
                      ),

                      child: Column(

                        mainAxisAlignment: MainAxisAlignment.center,

                        children: const [

                          Text(
                            'Event Name1',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            'Preparation Time',
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            '10:00 AM - 12:00 PM',
                            style: TextStyle(
                              fontSize: 11,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Menu',
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(

                    child: Container(

                      decoration: BoxDecoration(

                        border: Border(

                          top: BorderSide(
                            color: Colors.grey.shade300,
                          ),
                        ),
                      ),

                      child: Column(

                        mainAxisAlignment: MainAxisAlignment.center,

                        children: const [

                          Text(
                            'Event Name1',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          SizedBox(height: 6),

                          Text(
                            'Serve Time',
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),

                          SizedBox(height: 4),

                          Text(
                            '12:00 PM - 2:30 PM',
                            style: TextStyle(
                              fontSize: 11,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Live Counter',
                            style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
  Widget _timeBox({
    required String title,
    required String time,
    required String action,
  }) {

    return Padding(

      padding: const EdgeInsets.symmetric(horizontal: 4),

      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            time,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            action,
            style: const TextStyle(
              color: Colors.green,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _staffSection(double screenWidth) {

    return Column(

      children: [

        _greenBar(screenWidth),

        const SizedBox(height: 14),

        SizedBox(
          width: screenWidth * 1.2,
          child: _yellowBar(screenWidth),
        ),

        const SizedBox(height: 14),

        SizedBox(
          width: screenWidth * 1.5,
          child: _greenBar(screenWidth),
        ),

        const SizedBox(height: 14),

        Padding(
          padding: const EdgeInsets.only(right: 40),
          child: _greenBar(screenWidth),
        ),

        const SizedBox(height: 14),

        SizedBox(
          width: screenWidth * 1.3,
          child: _yellowBar(screenWidth),
        ),

        const SizedBox(height: 14),

        SizedBox(
          width: screenWidth * 1.6,
          child: _greenBar(screenWidth),
        ),
      ],
    );
  }

  Widget _greenBar(double screenWidth) {

    return _staffBar(
      screenWidth,
      bgColor: const Color(0xFFDDF5E8),
      textColor: Colors.green,
    );
  }

  Widget _yellowBar(double screenWidth) {

    return _staffBar(
      screenWidth,
      bgColor: const Color(0xFFF8F3D9),
      textColor: Colors.orange,
    );
  }

  Widget _staffBar(
      double screenWidth, {
        required Color bgColor,
        required Color textColor,
      }) {

    return Container(

      height: 42,

      margin: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
      ),

      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
      ),

      decoration: BoxDecoration(

        color: bgColor,

        borderRadius: BorderRadius.circular(4),
      ),

      child: Row(

        children: [

          Text(
            '3:45/8hour',
            style: TextStyle(
              color: textColor,
              fontSize: 13,
            ),
          ),

          const Spacer(),

          Text(
            'Rajeev Singh',
            style: TextStyle(
              color: textColor,
              fontSize: 13,
            ),
          ),

          SizedBox(width: screenWidth * 0.02),

          Container(
            width: 1,
            height: 18,
            color: textColor,
          ),

          SizedBox(width: screenWidth * 0.02),

          Text(
            'Head Chef',
            style: TextStyle(
              color: textColor,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}