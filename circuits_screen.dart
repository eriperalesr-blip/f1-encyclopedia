import 'package:flutter/material.dart';
import '../models/circuit.dart';
import '../services/f1_api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/state_widgets.dart';
import 'circuit_detail_screen.dart';

class CircuitsScreen extends StatefulWidget {
  const CircuitsScreen({super.key});

  @override
  State<CircuitsScreen> createState() => _CircuitsScreenState();
}

class _CircuitsScreenState extends State<CircuitsScreen> {
  final _api = F1ApiService();
  late Future<List<Circuit>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getAllCircuitsEverUsed();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CIRCUITOS')),
      body: Column(
        children: [
          const RacingStripe(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _query = v.toLowerCase()),
              decoration: const InputDecoration(
                hintText: 'Buscar circuito o país...',
                prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Circuit>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LoadingView();
                }
                if (snapshot.hasError) {
                  return ErrorView(
                    message: '${snapshot.error}',
                    onRetry: () => setState(() => _future = _api.getAllCircuitsEverUsed()),
                  );
                }
                var circuits = snapshot.data!;
                if (_query.isNotEmpty) {
                  circuits = circuits
                      .where((c) =>
                          c.circuitName.toLowerCase().contains(_query) ||
                          c.country.toLowerCase().contains(_query))
                      .toList();
                }
                return ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: circuits.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final c = circuits[index];
                    return Material(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => CircuitDetailScreen(circuit: c)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              const Icon(Icons.route, color: AppColors.racingRed),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(c.circuitName,
                                        style: const TextStyle(fontWeight: FontWeight.w700)),
                                    Text('${c.locality}, ${c.country}',
                                        style: const TextStyle(
                                            color: AppColors.textSecondary, fontSize: 12)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
