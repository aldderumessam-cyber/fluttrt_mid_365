import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/match.dart';
import '../widgets/match_card.dart';

class ScoresPage extends StatefulWidget {
  const ScoresPage({super.key});

  @override
  State<ScoresPage> createState() => _ScoresPageState();
}

class _ScoresPageState extends State<ScoresPage> {
  bool isLive = false;

  final List<Match> _favoriteMatches = const [
    Match(
      homeTeam: 'ليغربول',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/0c/Liverpool_FC.svg/100px-Liverpool_FC.svg.png',
      awayTeam: 'بورنموت',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/e/e5/AFC_Bournemouth_%282013%29.svg/100px-AFC_Bournemouth_%282013%29.svg.png',
      homeScore: '2',
      awayScore: '4',
      status: 'انتهت',
    ),
  ];

  final List<Match> _yesterdayMatches = const [
    Match(
      homeTeam: 'يوفنتوس',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/0b/Juventus_IF_%28logo%29.svg/100px-Juventus_IF_%28logo%29.svg.png',
      awayTeam: 'إنتر ميلان',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/0/05/FC_Internazionale_Milano_2021.svg/100px-FC_Internazionale_Milano_2021.svg.png',
      homeScore: '1',
      awayScore: '0',
      status: 'انتهت',
    ),
    Match(
      homeTeam: 'روما',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/f/f7/AS_Roma_logo_%282017%29.svg/100px-AS_Roma_logo_%282017%29.svg.png',
      awayTeam: 'لاتسيو',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/e/e1/S.S._Lazio_logo_%282017%29.svg/100px-S.S._Lazio_logo_%282017%29.svg.png',
      homeScore: '2',
      awayScore: '2',
      status: 'انتهت',
    ),
  ];

  final List<Match> _spanishMatches = const [
    Match(
      homeTeam: 'برشلونة',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/4/47/FC_Barcelona_%28crest%29.svg/100px-FC_Barcelona_%28crest%29.svg.png',
      awayTeam: 'ريال مدريد',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/5/52/Real_Madrid_CF.svg/100px-Real_Madrid_CF.svg.png',
      homeScore: '2',
      awayScore: '1',
      status: 'انتهت',
    ),
    Match(
      homeTeam: 'أتلتيكو مدريد',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/f/f4/Atl%C3%A9tico_Madrid_2017_logo.svg/100px-Atl%C3%A9tico_Madrid_2017_logo.svg.png',
      awayTeam: 'إشبيلية',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/3/30/Sevilla_FC_logo.svg/100px-Sevilla_FC_logo.svg.png',
      homeScore: '1',
      awayScore: '1',
      status: 'جاري اللعب',
    ),
    Match(
      homeTeam: 'فالنسيا',
      homeLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/d/df/Valencia_CF_logo.svg/100px-Valencia_CF_logo.svg.png',
      awayTeam: 'فياريال',
      awayLogo: 'https://upload.wikimedia.org/wikipedia/en/thumb/7/70/Villarreal_CF_logo.svg/100px-Villarreal_CF_logo.svg.png',
      homeScore: '0',
      awayScore: '0',
      status: 'انتهت',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          toolbarHeight: 80.0,
          title: Padding(
            padding: const EdgeInsets.only(top: 25.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.search,
                      color: AppColors.inactiveText,
                      size: 28,
                    ),
                    const SizedBox(width: 16),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: AppColors.inactiveText,
                          size: 28,
                        ),
                        Positioned(
                          top: 8,
                          child: Text(
                            '23',
                            style: TextStyle(
                              color: isLive ? Colors.black : AppColors.inactiveText,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Row(
                      children: [
                        Switch(
                          value: isLive,
                          onChanged: (value) {
                            setState(() {
                              isLive = value;
                            });
                          },
                          activeColor: AppColors.primaryBlue,
                          activeTrackColor: Colors.lightBlue.shade100,
                          inactiveTrackColor: Colors.grey.shade400,
                          inactiveThumbColor: Colors.white,
                        ),
                        const Text(
                          'Live',
                          style: TextStyle(
                            color: AppColors.inactiveText,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Text(
                  '365',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      const Text(
                        'جميع النتائج',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 4.0),
                        height: 2,
                        width: 100,
                        color: AppColors.primaryBlue,
                      ),
                    ],
                  ),
                  const SizedBox(width: 24),
                  const Text(
                    'نتائجي',
                    style: TextStyle(
                      color: AppColors.inactiveText,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(child: _buildDateSection('الجمعة 12 أغسطس', '12 مباراة', _favoriteMatches)),
        SliverToBoxAdapter(child: _buildDateSection('الخميس 11 أغسطس', '8 مباريات', _yesterdayMatches)),
        SliverToBoxAdapter(child: _buildDateSection('الأربعاء 10 أغسطس', '10 مباريات', _spanishMatches)),
      ],
    );
  }

  Widget _buildDateSection(String date, String matchCount, List<Match> matches) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                date,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '($matchCount)',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.bottomNavUnselected,
                ),
              ),
            ],
          ),
        ),
        ...matches.map((match) => MatchCard(match: match)),
      ],
    );
  }
}