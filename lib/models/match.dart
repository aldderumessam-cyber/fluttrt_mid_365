class Match {
  final String homeTeam;
  final String homeLogo;
  final String awayTeam;
  final String awayLogo;
  final String homeScore;
  final String awayScore;
  final String status;
  final String? aggregate;

  const Match({
    required this.homeTeam,
    required this.homeLogo,
    required this.awayTeam,
    required this.awayLogo,
    required this.homeScore,
    required this.awayScore,
    required this.status,
    this.aggregate,
  });
}