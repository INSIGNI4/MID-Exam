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
              title: const Text('SETTINGS'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('ABOUT'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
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
                color: Colors.red,
              ),
            ),
          ),



          Padding(padding: EdgeInsets.symmetric(horizontal: 35.0),
            child: Text('',
              style: TextStyle(
                fontSize: 20,
                color: Colors.red,
                fontWeight: FontWeight.bold,


              ),
            ),),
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
class StepOne extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('New Page'),
      ),
      body: Center(
        child: Text(
          'Welcome to the New Page!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}