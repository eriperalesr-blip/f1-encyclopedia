import 'package:flutter/material.dart';
import '../models/driver.dart';
import '../models/constructor.dart';
import '../models/race.dart';
import '../services/f1_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/state_widgets.dart';

class CurrentSeasonScreen extends StatefulWidget {
  const CurrentSeasonScreen({super.key});

  @override
  State<CurrentSeasonScreen> createState() => _CurrentSeasonScreenState();
}

class _CurrentSeasonScreenState extends State<CurrentSeasonScreen>
    with SingleTickerProviderStateMixin {
  final _api = F1ApiService();
  late Future<_CurrentSeasonData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_CurrentSeasonData> _load() async {
    final results = await Future.wait([
      _api.getDriverStandings(),
      _api.getConstructorStandings(),
      _api.getRaceSchedule(),
    ]);
    return _CurrentSeasonData(
      drivers: results[0] as List<DriverStanding>,
      constructors: results[1] as List<ConstructorStanding>,
      races: results[2] as List<Race>,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TEMPORADA ACTUAL'),
          bottom: const TabBar(
            indicatorColor: AppColors.racingRed,
            labelColor: AppColors.textPrimary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: 'Pilotos'),
              Tab(text: 'Escuderías'),
              Tab(text: 'Calendario'),
            ],
          ),
        ),
        body: Column(
          children: [
            const RacingStripe(),
            Expanded(
              child: FutureBuilder<_CurrentSeasonData>(
                future: _future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const LoadingView();
                  }
                  if (snapshot.hasError) {
                    return ErrorView(
                      message: '${snapshot.error}',
                      onRetry: () => setState(() => _future = _load()),
                    );
                  }
                  final data = snapshot.data!;
                  return TabBarView(
                    children: [
                      _DriverStandingsList(standings: data.drivers),
                      _ConstructorStandingsList(standings: data.constructors),
                      _RaceScheduleList(races: data.races),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CurrentSeasonData {
  final List<DriverStanding> drivers;
  final List<ConstructorStanding> constructors;
  final List<Race> races;
  _CurrentSeasonData({required this.drivers, required this.constructors, required this.races});
}

class _DriverStandingsList extends StatelessWidget {
  final List<DriverStanding> standings;
  const _DriverStandingsList({required this.standings});

  @override
  Widget build(BuildContext context) {
    if (standings.isEmpty) {
      return const Center(
        child: Text('Aún no hay clasificación para esta temporada',
            style: TextStyle(color: AppColors.textSecondary)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: standings.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final s = standings[index];
        final color = AppColors.teamColor(s.constructorId);
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border(left: BorderSide(color: color, width: 5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(
                width: 32,
                child: Text(
                  s.position,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textSecondary),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.driver.fullName,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    Text(s.constructorName,
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Text('${s.points} pts',
                  style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.accentGold)),
            ],
          ),
        );
      },
    );
  }
}

class _ConstructorStandingsList extends StatelessWidget {
  final List<ConstructorStanding> standings;
  const _ConstructorStandingsList({required this.standings});

  @override
  Widget build(BuildContext context) {
    if (standings.isEmpty) {
      return const Center(
        child: Text('Aún no hay clasificación para esta temporada',
            style: TextStyle(color: AppColors.textSecondary)),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: standings.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final s = standings[index];
        final color = AppColors.teamColor(s.constructor.constructorId);
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border(left: BorderSide(color: color, width: 5)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(
                width: 32,
                child: Text(s.position,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.textSecondary)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(s.constructor.name,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ),
              Text('${s.points} pts',
                  style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.accentGold)),
            ],
          ),
        );
      },
    );
  }
}

class _RaceScheduleList extends StatelessWidget {
  final List<Race> races;
  const _RaceScheduleList({required this.races});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: races.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final r = races[index];
        final dt = r.dateTime;
        final isPast = dt != null && dt.isBefore(now);
        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(
                isPast ? Icons.flag : Icons.schedule,
                color: isPast ? AppColors.textSecondary : AppColors.success,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ronda ${r.round} · ${r.raceName}',
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text('${r.circuit.circuitName} — ${r.circuit.country}',
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Text(r.date, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ],
          ),
        );
      },
    );
  }
}
