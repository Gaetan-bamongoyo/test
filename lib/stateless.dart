import 'package:flutter/material.dart';

class PageStateless extends StatelessWidget {
  const PageStateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Unim news"),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.image)),
          IconButton(onPressed: () {}, icon: Icon(Icons.home)),
        ],
        backgroundColor: Colors.yellow,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                "Container 1",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(backgroundColor: Colors.blue, radius: 30),
              CircleAvatar(backgroundColor: Colors.red, radius: 30),
              CircleAvatar(backgroundColor: Colors.brown, radius: 30),
              CircleAvatar(backgroundColor: Colors.yellow, radius: 30),
            ],
          ),
          SizedBox(height: 10),
          ElevatedButton(onPressed: () {}, child: Text("Enregistrer")),
          SizedBox(height: 10,),
          Image.network("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQNDigK6yN1t0Mwbmp6GO_FDx326Y7PjIUc5g&s"),
        ],
      ),
    );
  }
}
