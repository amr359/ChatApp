import 'package:flutter/material.dart';
import 'package:untitled2/pages/signup.dart';

class Startup extends StatefulWidget {
  const Startup({super.key});

  @override
  State<Startup> createState() => _StartupState();
}

class _StartupState extends State<Startup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Center(child:
      Column(children: [Text("Welcome To The Chat App"),
        ElevatedButton(onPressed:(){ Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));

        }, child: Text("Get Started"))



      ],


      )



    ,))
    ;
  }
}

