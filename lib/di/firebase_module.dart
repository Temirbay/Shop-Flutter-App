import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get_it/get_it.dart';

import '../firebase_options.dart';

Future<void> registerFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final firebaseAuth = FirebaseAuth.instance;
  GetIt.I.registerSingleton(firebaseAuth);

  final firebaseDatabase = FirebaseDatabase.instance;
  GetIt.I.registerSingleton(firebaseDatabase);
}
