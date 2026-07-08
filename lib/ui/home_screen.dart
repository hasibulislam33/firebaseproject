import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_project/model/footbal_model.dart';
import 'package:flutter/material.dart';

import '../add_new_match.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<FootbalModel> _list = [];
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    final team1Namecontroller = TextEditingController();
    final teamN2amecontroller = TextEditingController();
    final team1Scorecontroller = TextEditingController();
    final team2Scorentroller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Football Live Score"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: StreamBuilder(
          stream: _firestore.collection("football").snapshots(),
          builder: (context, asyncSnapshot) {
            if (asyncSnapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (asyncSnapshot.error != null) {
              return Center(child: Text("Error ${asyncSnapshot.error}"));
            }
            if (asyncSnapshot.hasData) {
              _list.clear();
              for (QueryDocumentSnapshot<Map<String, dynamic>> doc
                  in asyncSnapshot.data!.docs) {
                _list.add(FootbalModel.fromJson(doc.data()));
              }
              return ListView.separated(
                itemCount: _list.length,
                itemBuilder: (_, index) {
                  final list = _list[index];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 8,
                        backgroundColor: list.isRunning
                            ? Colors.green
                            : Colors.grey,
                      ),
                      title: Text("${list.team1name} vs ${list.team2name}"),
                      subtitle: Column(
                        children: [
                          Text("Winning Team: ${list.winnerTeam}"),
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (builder) {
                                      void showUpdatemodel(FootbalModel match){
                                        team1Namecontroller.text = match.team1name;
                                        teamN2amecontroller.text = match.team2name;
                                        team1Scorecontroller.text = match.team1Score as String;
                                        team2Scorentroller.text = match.team2Score as String;

                                      }
                                      return AlertDialog(
                                        title: Text("Update team data"),
                                        content: Column(
                                          mainAxisAlignment: .spaceEvenly,
                                          mainAxisSize: .min,
                                          children: [
                                            TextFormField(
                                              controller: team1Namecontroller,
                                              decoration: InputDecoration(
                                                hint: Text(""),
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            TextFormField(
                                              controller: teamN2amecontroller,
                                              decoration: InputDecoration(
                                                hint: Text(""),
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            TextFormField(
                                              controller: team1Scorecontroller,
                                              decoration: InputDecoration(
                                                hint: Text(""),
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                            TextFormField(
                                              controller: team2Scorentroller,
                                              decoration: InputDecoration(
                                                hint: Text(""),
                                              ),
                                            ),
                                            SizedBox(height: 5),
                                          ],
                                        ),
                                        actions: [
                                          Row(
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {},
                                                child: Text("Pending?"),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {},
                                                child: Text("End match"),
                                              ),
                                            ],
                                          ),
                                          Center(
                                            child: ElevatedButton(
                                              onPressed: () {},
                                              child: Text("Submit"),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.edit, size: 20),
                              ),
                              IconButton(
                                onPressed: () {
                                  showDialog(
                                    context: (context),
                                    builder: (build) {
                                      return AlertDialog(
                                        title: Text("Are you sure to delete"),
                                        actions: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Text("Cancel"),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  final doc = asyncSnapshot
                                                      .data!
                                                      .docs[index];
                                                  _firestore
                                                      .collection("football")
                                                      .doc(doc.id)
                                                      .delete();
                                                  Navigator.pop(context);
                                                },
                                                child: Text("Delete"),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                icon: Icon(Icons.delete, size: 20),
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: Text(
                        "${list.team1Score} : ${list.team2Score}",
                        style: TextStyle(fontSize: 25),
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, index) => Divider(),
              );
            }
            return SizedBox();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddNewMatch()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
