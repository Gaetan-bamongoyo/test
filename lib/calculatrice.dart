import 'package:flutter/material.dart';

class CalculatricePage extends StatefulWidget {
  const CalculatricePage({super.key});

  @override
  State<CalculatricePage> createState() => _CalculatricePageState();
}

class _CalculatricePageState extends State<CalculatricePage> {
  TextEditingController valeur1 = TextEditingController();
  TextEditingController valeur2 = TextEditingController();
  double resultat = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculatrice"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormField(
                controller: valeur1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("Valeur 1")
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: valeur2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  label: Text("Valeur 2")
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                setState(() {
                  resultat = double.parse(valeur1.text) + double.parse(valeur2.text); 
                });
              }, child: Text("Addition")),
              ElevatedButton(onPressed: (){
                setState(() {
                  resultat = double.parse(valeur1.text) - double.parse(valeur2.text); 
                });
              }, child: Text("Soustraction")),
              ElevatedButton(onPressed: (){
                setState(() {
                  resultat = double.parse(valeur1.text) * double.parse(valeur2.text); 
                });
              }, child: Text("Multiplication")),
              ElevatedButton(onPressed: (){
                setState(() {
                  resultat = double.parse(valeur1.text) / double.parse(valeur2.text); 
                });
              }, child: Text("Division")),
              SizedBox(height: 10,),
              Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black
                ),
                child: Text(' le resultat est : ${resultat}', style: TextStyle(color: Colors.white, fontSize: 20),),
              ),
              ElevatedButton(onPressed: (){}, child: Text("initialiser")),
              SizedBox(height: 10,),
            ],
          ),
        ),
      ),
    );
  }
}