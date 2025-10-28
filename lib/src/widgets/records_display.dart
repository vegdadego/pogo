import 'package:flutter/material.dart';
import '../records_manager.dart';

class RecordsDisplay extends StatefulWidget {
  const RecordsDisplay({super.key});

  @override
  State<RecordsDisplay> createState() => _RecordsDisplayState();
}

class _RecordsDisplayState extends State<RecordsDisplay> {
  List<int> records = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    final loadedRecords = await RecordsManager.getRecords();
    setState(() {
      records = loadedRecords;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xff4a90e2)),
      );
    }

    if (records.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'No hay récords aún.\n¡Sé el primero en establecer uno!',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xff4a90e2).withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            '🏆 MEJORES RÉCORDS 🏆',
            style: TextStyle(
              color: Color(0xff4a90e2),
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          ...records.asMap().entries.map((entry) {
            final index = entry.key;
            final score = entry.value;
            final position = index + 1;

            return Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _getPositionColor(position).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _getPositionColor(position).withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        _getPositionIcon(position),
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '#$position',
                        style: TextStyle(
                          color: _getPositionColor(position),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '$score puntos',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _getPositionColor(int position) {
    switch (position) {
      case 1:
        return const Color(0xfff39c12); // Oro
      case 2:
        return const Color(0xff95a5a6); // Plata
      case 3:
        return const Color(0xffcd7f32); // Bronce
      default:
        return const Color(0xff4a90e2); // Azul
    }
  }

  String _getPositionIcon(int position) {
    switch (position) {
      case 1:
        return '🥇';
      case 2:
        return '🥈';
      case 3:
        return '🥉';
      default:
        return '🏅';
    }
  }
}
