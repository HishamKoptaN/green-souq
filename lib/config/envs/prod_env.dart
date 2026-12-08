import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

import '../env.dart';
import '../firebase/prod/firebase_options.dart';

class ProdEnv extends Env {
  @override
  String get envName {
    return 'prod';
  }

  @override
  FirebaseOptions get firebaseOptions {
    return ProdFirebaseOptions.currentPlatform;
  }

  @override
  String get baseUrl {
    return 'https://europe-west1-green-soouq.cloudfunctions.net';
  }

  @override
  String get authBaseUrl {
    return '$baseUrl/api/v1/auth/';
  }

  @override
  String get userBaseUrl {
    return '$baseUrl/api/v1/user/';
  }

  @override
  String get clientId {
    return '414244773229-kpqi8s9fc2iab3pmu44413tcudcr6fut.apps.googleusercontent.com';
  }

  @override
  String get serverClientId {
    return '414244773229-kpqi8s9fc2iab3pmu44413tcudcr6fut.apps.googleusercontent.com';
  }

  @override
  String get webVapidKey {
    return const String.fromEnvironment(
      'VAPID_KEY',
      defaultValue: 'BBsKSGTPosLI_qc5Dk4Mn-U7bbJ9LCy9OFr1bdOief2-rxHay5FYui1dGo7YPNxyqyZOvPcx0qs_w_X7nj4N5Cc',
    );
  }
}
