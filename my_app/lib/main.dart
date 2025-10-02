import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(MyApp());
}

// Main Application Widget
class MyApp extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Navigation Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(), // Set the initial screen
    );
  }
}

// Home Page (First Screen)
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),

      ),
      body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
              child: Text(
                'How to Cook Pancit Canton',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,

                ),
              ),
            ),
            Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
            child: Center(
              child: Image.asset(
                'pancit_canton.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTracer) => Text(
                  'missing logo',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                  ),
                ),

              ),
            ),


            ),
            Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
              child: Center(
                child: Text('Bringing Everyday Comfort and Happiness \n'
                  'Lucky Me! Pancit Canton Sweet & Spicy''',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,




                ),
              ),)


            ),
          ]
      ),


      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Image.network(
                'assets/pancit_canton.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTracer) => Text(
                  'missing logo',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                  ),
                ),

              ),
            ),


            // onTap: () {
            //   // Navigator.pop(context);
            //
            //   Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => StepOne()));
            //
            // },
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Step 1'),

              onTap: () {
                Navigator.pop(context);

                Navigator.push(context, MaterialPageRoute(builder: (context) => StepOne()),
                );

              },

            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Step 2'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(context, MaterialPageRoute(builder: (context) => StepTwo()),
                );

              },
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Step 3'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(context, MaterialPageRoute(builder: (context) => StepThree()),
                );

              },
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Well Done!'),
              onTap: () {
                Navigator.pop(context);

                Navigator.push(context, MaterialPageRoute(builder: (context) => Finished()),
                );

              },
            ),
          ],
        ),
      ),


      // body: Center(
      //   child: GestureDetector(
      //     onTap: () {
      //       // Navigate to NewPage when tapped
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(builder: (context) => NewPage()),
      //       );
      //     },
      //     child: Container(
      //       padding: EdgeInsets.all(16.0),
      //       decoration: BoxDecoration(
      //         color: Colors.blue,
      //         borderRadius: BorderRadius.circular(8.0),
      //       ),
      //       child: Text(
      //         'Tap to go to New Page',
      //         style: TextStyle(color: Colors.white, fontSize: 16),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}

// New Page (Second Screen)

// class HomePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('New Page'),
//       ),
//       body: Center(
//         child: Text(
//           'Welcome to the New Page!',
//           style: TextStyle(fontSize: 20),
//         ),
//       ),
//     );
//   }
// }

class StepOne extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Process'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Text(
              'Step 1',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),

          Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
              child: Center(
                child: Image.asset(
                  'step1.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    'missing logo',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
              child: Center(
                child: Image.network(
                  '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    '',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),

        ],

      ),

    );
  }
}

class StepTwo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Process'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Text(
              'Step 2',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),

          Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
              child: Center(
                child: Image.asset(
                  'step2.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    'missing logo',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
              child: Center(
                child: Image.network(
                  '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    '',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),

        ],

      ),
    );
  }
}

class StepThree extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Process'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Text(
              'Step 3',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),

          Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
              child: Center(
                child: Image.asset(
                  'step3.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    'missing logo',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
              child: Center(
                child: Image.network(
                  '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    '',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),

        ],

      ),
    );
  }
}


class Finished extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Process'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
            child: Text(
              'Great Job!',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),

          Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
              child: Center(
                child: Image.asset(
                  'step4.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    'missing logo',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),
          Padding(padding: const EdgeInsets.fromLTRB(16.5, 25.5, 16.5, 8.10),
              child: Center(
                child: Image.network(
                  '',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTracer) => Text(
                    '',
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 24,
                    ),
                  ),

                ),
              )
          ),

        ],

      ),
    );
  }
}