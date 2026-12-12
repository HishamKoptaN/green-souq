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
    return 'https://europe-west1-green-soouq.cloudfunctions.net/api';
  }

  @override
  String get authBaseUrl {
    return '$baseUrl/auth/';
  }

  @override
  String get userBaseUrl {
    return '$baseUrl/user/';
  }

  @override
  @override
  String get oauthRedirectUrl {
    return const String.fromEnvironment(
      'OAUTH_REDIRECT_URL',
      defaultValue: 'https://green-soouq.web.app/',
    );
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
  String get supabaseUrl {
    return const String.fromEnvironment(
      'SUPABASE_URL',
      defaultValue: 'https://mqjhxrtmopaokldlyqyk.supabase.co',
    );
  }

  @override
  String get supabaseAnonKey {
    return const String.fromEnvironment(
      'SUPABASE_ANON_KEY',
      defaultValue: 'sb_publishable_vYdUrvZRCEA5AuOiO_u8TQ_0U2xyTg_',
    );
  }

  @override
  String get cloudinaryCloudName {
    return const String.fromEnvironment(
      'CLOUDINARY_CLOUD_NAME',
      defaultValue: 'code16',
    );
  }

  @override
  String get cloudinaryUploadPreset {
    return const String.fromEnvironment(
      'CLOUDINARY_UPLOAD_PRESET',
      defaultValue: 'green_souq_unsigned',
    );
  }

  @override
  String get webVapidKey {
    return const String.fromEnvironment(
      'VAPID_KEY',
      defaultValue: 'BBsKSGTPosLI_qc5Dk4Mn-U7bbJ9LCy9OFr1bdOief2-rxHay5FYui1dGo7YPNxyqyZOvPcx0qs_w_X7nj4N5Cc',
    );
  }
}
