import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter responsive ui design',
      debugShowCheckedModeBanner: false,
      home: const ResponsiveUi(),
    );
  }
}

// we are going to create two widgets and that will display as per the screen size
// if the screen size is less than 600 then we will display the mobile widget
// if the screen size is more than 600 then we will display the tablet widget

// first I am going to execute on tablet
// now using terminal we execute on mobile

class ResponsiveUi extends StatefulWidget {
  const ResponsiveUi({super.key});

  @override
  State<ResponsiveUi> createState() => _ResponsiveUiState();
}

class _ResponsiveUiState extends State<ResponsiveUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // here we set title to the app
      appBar: AppBar(
        title: const Text('Responsive Design Example'),
      ),
      // in blody block we gave layout builder which will help us to build the widget as per the screen size
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 600) {
              // now we have to create two widgets one for mobile and one for tablet
              return MobileWidget();
            } else {
              return TabletWidget();
            }
          },
        ),
      ),
    );
  }
}

// this widget is for mobile
Widget MobileWidget() {
  return Container(
    child: Text(
      'this is mobile widget',
      style: TextStyle(color: Colors.white),
    ),
    height: 200,
    width: 500,
    color: Colors.red,
  );
}

// this widget is for tablet
Widget TabletWidget() {
  return Container(
    child: Text(
      'this is Tablet widget',
      style: TextStyle(color: Colors.white),
    ),
    height: 200,
    width: 500,
    color: Colors.green,
  );
}

// we got a green container with text this is tablet widget
// now we will run on mobile

// there are very good extensions which will help us to write dart codes
// dart(Syntax highlighting, code completion, formatting) by Dart Code
// Dart Getters and setters


// we ran the same code on two devices 
// and