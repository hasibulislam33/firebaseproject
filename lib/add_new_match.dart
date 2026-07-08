import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddNewMatch extends StatefulWidget {
  const AddNewMatch({super.key});

  @override
  State<AddNewMatch> createState() => _AddNewMatchState();
}

class _AddNewMatchState extends State<AddNewMatch> {

  bool? isPending;

  final team1name = TextEditingController();
  final team2name = TextEditingController();
  final team1score = TextEditingController();
  final team2score = TextEditingController();
  final winnerTeam = TextEditingController();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void dispose() {
    team1name.dispose();
    team2name.dispose();
    team1score.dispose();
    team2score.dispose();
    winnerTeam.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add new match",
        style: TextStyle(
          color: Colors.white
        ),),
        backgroundColor: Colors.orange,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 40,),
              Center(
                child: Text("Enter Team Name",
                  style: TextStyle(
                      fontSize: 25
                  ),) ,
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisSize: .min,
                mainAxisAlignment: .spaceBetween,
                children: [
                  Flexible(
                    child: TextFormField(
                      controller: team1name,
                      decoration: InputDecoration(
                        hint: Text("Team 1 Name",
                        style: TextStyle(
                          color: Colors.grey
                        ),),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        )
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Flexible(
                    child: TextFormField(
                      controller: team2name,
                      decoration: InputDecoration(
                          hint: Text("Team 2 Name",
                            style: TextStyle(
                                color: Colors.grey
                            ),),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                          )
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Center(
                child: Text("Enter Team Score",
                  style: TextStyle(
                      fontSize: 25
                  ),) ,
              ),
              Row(
                mainAxisSize: .min,
                mainAxisAlignment: .spaceBetween,
                children: [
                  Flexible(
                    child: TextFormField(
                      controller: team1score,
                      decoration: InputDecoration(
                          hint: Text("Team 1 Score",
                            style: TextStyle(
                                color: Colors.grey
                            ),),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                          )
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Flexible(
                    child: TextFormField(
                      controller: team2score,
                      decoration: InputDecoration(
                          hint: Text("Team 2 Score",
                            style: TextStyle(
                                color: Colors.grey
                            ),),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20)
                          )
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  Text("match Status",
                    style: TextStyle(
                        fontSize: 18
                    ),),
                  ElevatedButton(onPressed: (){
                    setState(() {});
                    isPending = true;
                  }, child: Text("Pending")),
                  ElevatedButton(onPressed: (){
                    setState(() {});
                    isPending = false;
                  }, child: Text("End")),
                ],
              ),
              SizedBox(height: 10,),
              Row(
                children: [
                  Flexible(
                    child: TextFormField(
                      controller: winnerTeam,
                      decoration: InputDecoration(
                        hint: Text("Enter winner team name",
                        style: TextStyle(
                          color: Colors.grey
                        ),),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                        )
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10,),
              ElevatedButton(onPressed: (){
                _firestore.collection("football").add({
                  "team1_name": team1name.text,
                  "team2_name": team2name.text,
                  "team1_score": int.parse(team1score.text),
                  "team2_score": int.parse(team2score.text),
                  "winner_team": isPending == false?  winnerTeam.text: "Pending",
                  "is_running": isPending,}
                );
                Navigator.pop(context);

              }, child: Text("Submit"))
        
            ],
          ),
        ),
      ),
    );
  }
}