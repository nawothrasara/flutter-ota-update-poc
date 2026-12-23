import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  runApp(const UpdatePracticeApp());
}

class UpdatePracticeApp extends StatelessWidget {
  const UpdatePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Update Practice',
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Reads the version from the installed app itself, not from a constant in
  // our code, so it is always the version that is really installed.
  final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  void _checkForUpdate() {
    // Phase 2 will replace this with a real request to the update server.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Update server is not set up yet')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FutureBuilder<PackageInfo>(
              future: _packageInfo,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Text('Could not read the app version');
                }
                final info = snapshot.data;
                if (info == null) return const CircularProgressIndicator();
                return Column(
                  children: [
                    Text(
                      'Version ${info.version}',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    Text('Build ${info.buildNumber}'),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _checkForUpdate,
              icon: const Icon(Icons.system_update),
              label: const Text('Check for update'),
            ),
          ],
        ),
      ),
    );
  }
}