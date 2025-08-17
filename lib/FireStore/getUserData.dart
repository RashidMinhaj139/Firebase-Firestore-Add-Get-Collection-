import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Getuserdata extends StatefulWidget {
  const Getuserdata({super.key});

  @override
  State<Getuserdata> createState() => _GetuserdataState();
}

class _GetuserdataState extends State<Getuserdata> {
  // getUserfromFirestore() {
  CollectionReference CompanyData = FirebaseFirestore.instance.collection(
    'Company',
  );

  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<DocumentSnapshot>(
        future: CompanyData.doc('aNuysB7MxQTOSmwxO5L4').get(),
        builder:
            (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
              if (snapshot.hasError) {
                return Text("Something went wrong");
              }

              if (snapshot.hasData && !snapshot.data!.exists) {
                return Text("Document does not exist");
              }

              if (snapshot.connectionState == ConnectionState.done) {
                Map<String, dynamic> CompanyData =
                    snapshot.data!.data() as Map<String, dynamic>;
                return Center(
                  child: Text("Company Name: ${CompanyData['Name']} "),
                );
              }

              return Text("loading");
            },
      ),
    );
  }
}
