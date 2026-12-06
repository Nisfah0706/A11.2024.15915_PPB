import 'package:flutter/material.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../utils/breakpoints.dart';
import '../widgets/task_tile.dart';
import 'about_screen.dart';
import 'task_form_screen.dart';

/// Adaptive home: 1 kolom (phone) / 2 kolom (tablet) / master-detail
/// (desktop) — keputusan lewat LayoutBuilder + breakpoint terpusat.
class AdaptiveHome extends StatefulWidget {
  const AdaptiveHome({super.key});

  @override
  State<AdaptiveHome> createState() => _AdaptiveHomeState();
}

class _AdaptiveHomeState extends State<AdaptiveHome> {
  final _repository = TaskRepository();

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);

    // Dynamic padding: margin ikut lebar layar, tapi dibatasi supaya
    // tidak lebar tak terbaca di tablet.
    final horizontal = (media.size.width * 0.04).clamp(12.0, 48.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('StudyTracker — Responsive'),
        actions: [
          IconButton(
            tooltip: 'Tentang',
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final tasks = _repository.tasks;

          if (width >= Breakpoints.desktop) {
            // TODO(student) P07-3: master-detail dua panel —
            // kiri list (SizedBox width 360), kanan detail placeholder.
            return _twoColumn(horizontal, tasks);
          }
          if (width >= Breakpoints.tablet) {
            return _twoColumn(horizontal, tasks);
          }
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontal),
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: TaskTile(task: tasks[i]),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TaskFormScreen(repository: _repository),
            ),
          );
          setState(() {});
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _twoColumn(double horizontal, List<Task> tasks) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 320, // kolom otomatis menyesuaikan lebar
          childAspectRatio: 2.4, // AspectRatio: jaga proporsi kartu
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: tasks.length,
        itemBuilder: (context, i) => TaskTile(task: tasks[i]),
      ),
    );
  }
}