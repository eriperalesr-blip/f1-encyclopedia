import 'package:flutter/material.dart';
import '../models/circuit.dart';
import '../theme/app_theme.dart';

class CircuitDetailScreen extends StatelessWidget {
  final Circuit circuit;
  const CircuitDetailScreen({super.key, required this.circuit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(circuit.circuitName)),
      body: ListView(
        children: [
          const RacingStripe(),
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(icon: Icons.location_city, label: 'Localidad', value: circuit.locality),
                _InfoRow(icon: Icons.flag, label: 'País', value: circuit.country),
                _InfoRow(
                    icon: Icons.gps_fixed,
                    label: 'Coordenadas',
                    value: '${circuit.lat}, ${circuit.lng}'),
                const SizedBox(height: 12),
                Text(
                  'Tip: puedes abrir estas coordenadas en un mapa (url_launcher) '
                  'o embeber un mapa con flutter_map / google_maps_flutter para '
                  'mostrar la ubicación exacta del trazado.',
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.racingRed, size: 20),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(color: AppColors.textSecondary)),
          Expanded(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}
