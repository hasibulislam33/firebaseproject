class FootbalModel {
  final String team1name;
  final String team2name;
  final int team1Score;
  final int team2Score;
  final bool isRunning;
  final String winnerTeam;

  FootbalModel({
    required this.team1name,
    required this.team2name,
    required this.team1Score,
    required this.team2Score,
    required this.isRunning,
    required this.winnerTeam,
  });

  factory FootbalModel.fromJson(Map<String, dynamic>jsondata){
    return FootbalModel(
        team1name: jsondata["team1_name"],
        team2name: jsondata["team2_name"],
        team1Score: jsondata["team1_score"],
        team2Score: jsondata["team2_score"],
        isRunning: jsondata["is_running"],
        winnerTeam: jsondata["winner_team"]);
  }
}
