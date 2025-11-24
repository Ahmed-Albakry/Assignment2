import 'package:flutter/material.dart';
import 'secondPage.dart';

void main() {
  runApp(MaterialApp(home: Field(),));
}

class Field extends StatefulWidget {
  const Field({super.key});

  @override
  State<Field> createState() => _FieldState();
}

class _FieldState extends State<Field> {

    TextEditingController field1 = TextEditingController();
    TextEditingController field2 = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return  Scaffold(
        appBar: AppBar(title: Text("Field Example"),),
        body: Container(
          padding: EdgeInsets.all(20),
          child:  Column(
            children: [
              TextField(
      
                controller: field1,
      
                decoration: const InputDecoration(
                  labelText: "First field",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(20))
      
                  )
                ),
              ),
                          const SizedBox(height: 20,),
      
               TextField(
      
                controller: field2,
      
                decoration: const InputDecoration(
                  labelText: "copy field",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.all(Radius.circular(20))
      
                  )
                ),
              ),
              const SizedBox(height: 20,),
      
              ElevatedButton(onPressed: (){
                field2.text = field1.text;
                setState(() {
                  
                });
              }, child: Text("Copy Text")),
              const SizedBox(width: 30,),

              ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>secondPage(data:field1.text),),);
              }, child: Text("Next Page"))
            ],
          ),
        ),
    );
  }
}