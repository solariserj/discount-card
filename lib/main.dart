import 'package:camera_app/viewmodels/storage_view_model.dart';
import 'package:camera_app/views/home_page.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var firebaseReady = false;
  try {
    await Firebase.initializeApp();
    firebaseReady = true;
  } catch (e) {
    // Firebase config files (GoogleService-Info.plist / google-services.json)
    // are not bundled yet — run the app without analytics.
    debugPrint('Firebase init failed: $e');
  }
  runApp(
    ChangeNotifierProvider(
      create: (_) => StorageViewModel(),
      child: MyApp(firebaseReady: firebaseReady),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.firebaseReady});

  final bool firebaseReady;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Discount Card App',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      navigatorObservers: [
        if (firebaseReady)
          FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance),
      ],
      home: const HomePage(),
    );
  }
}
