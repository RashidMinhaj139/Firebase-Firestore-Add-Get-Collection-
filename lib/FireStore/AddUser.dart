import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class Adduser extends StatefulWidget {
  @override
  State<Adduser> createState() => _AdduserState();
}

class _AdduserState extends State<Adduser> {
  addUserFunc() {
    FirebaseFirestore.instance
        .collection('Products123')
        .add({'Name': 'AML'})
        .then((onValue) => print('then===>${onValue}'))
        .catchError((error) => print('Error: ${error}'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            addUserFunc();
          },
          child: Text('Add User'),
        ),
      ),
    );
  }
}
