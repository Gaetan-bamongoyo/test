import 'package:flutter/material.dart';

class PhotoPage extends StatefulWidget {
  const PhotoPage({super.key});

  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Album personnel"),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/images/3.jpg"),
            Image.asset("assets/images/2.jpg"),
            Image.asset("assets/images/5.jpg"),
            Image.asset("assets/images/1.jpg")
          ],
        ),
      ),
    );
  }
}