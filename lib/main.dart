
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const RepostCleanerApp());
}

class RepostCleanerApp extends StatelessWidget {
  const RepostCleanerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Repost Cleaner',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101014),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB35CFF),
          brightness: Brightness.dark,
        ),
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('REPOST CLEANER'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),
            const Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('Manage your TikTok reposts easily.'),
            const SizedBox(height: 35),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF7027B8),
                    Color(0xFF32165C),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.repeat, size: 35),
                  SizedBox(height: 20),
                  Text('TOTAL REPOSTS'),
                  SizedBox(height: 10),
                  Text(
                    '0',
                    style: TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Waiting for TikTok connection'),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'QUICK ACTIONS',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'TikTok connection coming soon!',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.link),
                label: const Text('CONNECT TIKTOK'),
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManageReposts(),
                    ),
                  );
                },
                icon: const Icon(Icons.cleaning_services),
                label: const Text('MANAGE REPOSTS'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ManageReposts extends StatefulWidget {
  const ManageReposts({super.key});

  @override
  State<ManageReposts> createState() => _ManageRepostsState();
}

class _ManageRepostsState extends State<ManageReposts> {
  final List<String> reposts = [
    'Sample TikTok Video 1',
    'Sample TikTok Video 2',
    'Sample TikTok Video 3',
    'Sample TikTok Video 4',
    'Sample TikTok Video 5',
  ];

  final Set<int> selected = {};

  void selectAll(bool value) {
    setState(() {
      if (value) {
        selected.addAll(
          List.generate(reposts.length, (index) => index),
        );
      } else {
        selected.clear();
      }
    });
  }

  void removeSelected() {
    if (selected.isEmpty) return;

    final count = selected.length;

    setState(() {
      final indexes = selected.toList()
        ..sort((a, b) => b.compareTo(a));

      for (final index in indexes) {
        reposts.removeAt(index);
      }

      selected.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count demo items removed successfully!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allSelected =
        reposts.isNotEmpty && selected.length == reposts.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MANAGE REPOSTS'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF32165C),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  const Icon(Icons.repeat, size: 35),
                  const SizedBox(height: 10),
                  const Text('TOTAL REPOSTS'),
                  Text(
                    '${reposts.length}',
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('${selected.length} selected'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CheckboxListTile(
              title: const Text('SELECT ALL'),
              value: allSelected,
              onChanged: (value) {
                selectAll(value ?? false);
              },
            ),
            const Divider(),
            Expanded(
              child: reposts.isEmpty
                  ? const Center(
                      child: Text('No demo reposts remaining.'),
                    )
                  : ListView.builder(
                      itemCount: reposts.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: const Color(0xFF202027),
                          child: CheckboxListTile(
                            value: selected.contains(index),
                            onChanged: (value) {
                              setState(() {
                                if (value == true) {
                                  selected.add(index);
                                } else {
                                  selected.remove(index);
                                }
                              });
                            },
                            secondary: const Icon(
                              Icons.video_library,
                              size: 35,
                              color: Color(0xFFB35CFF),
                            ),
                            title: Text(reposts[index]),
                            subtitle: const Text('Demo video'),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed:
                    selected.isEmpty ? null : removeSelected,
                icon: const Icon(Icons.delete_outline),
                label: Text(
                  'REMOVE SELECTED (${selected.length})',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'DEMO MODE: Only sample items are removed.',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
