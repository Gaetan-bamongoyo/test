


import 'package:flutter/material.dart';

class FormulairePage extends StatefulWidget {
  const FormulairePage({super.key});

  @override
  State<FormulairePage> createState() => _FormulairePageState();
}

class _FormulairePageState extends State<FormulairePage> {
  TextEditingController nomController = TextEditingController();
  TextEditingController postnomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();

  String nom = '';
  String postnom = '';
  String prenom = '';

  Color color = Colors.green;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('formulaire'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 10,),
              TextFormField(
                controller: nomController,
                decoration: InputDecoration(
                  hintText: "ex : ABIO",
                  label: Text("Nom utilisateur"),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: postnomController,
                decoration: InputDecoration(
                  hintText: "ex : BAMONGOYO",
                  label: Text("Postnom utilisateur"),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                controller: prenomController,
                decoration: InputDecoration(
                  hintText: "ex : GAETAN",
                  label: Text("Prenom utilisateur"),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                setState(() {
                  color = Colors.yellow;
                  nom = nomController.text;
                  postnom = postnomController.text;
                  prenom = prenomController.text;
                });
              }, child: Text("Valider")),
              SizedBox(height: 10,),
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: color
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(nom),
                      Text(postnom),
                      Text(prenom)
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                setState(() {
                  color = Colors.green;
                  nomController.clear();
                  postnomController.clear();
                  prenomController.clear();
                });
              }, child: Text("Initialiser"))
            ],
          ),
        ),
      )
    );
  }
}