import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

import '../env.dart';
import '../firebase/dev/firebase_options.dart';

class DevEnv extends Env {
  @override
  String get envName {
    return 'dev';
  }

  @override
  FirebaseOptions get firebaseOptions {
    return DevFirebaseOptions.currentPlatform;
  }

  @override
  String get baseUrl {
    return const String.fromEnvironment(
      'DEV_API_URL',
      defaultValue: 'https://europe-west1-greensouq-dev.cloudfunctions.net/api',
    );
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
      defaultValue: 'https://greensoouq-dev.web.app/',
    );
  }

  @override
  String get clientId {
    return const String.fromEnvironment(
      'GOOGLE_CLIENT_ID',
      defaultValue: '732725114509-8470aulgd97seef94pn4598jh5dlc3bc.apps.googleusercontent.com',
    );
  }

  @override
  String get serverClientId {
    return const String.fromEnvironment(
      'GOOGLE_SERVER_CLIENT_ID',
      defaultValue: '732725114509-8470aulgd97seef94pn4598jh5dlc3bc.apps.googleusercontent.com',
    );
  }

  @override
  String get webVapidKey {
    return const String.fromEnvironment('VAPID_KEY', defaultValue: '');
  }

  @override
  String get supabaseUrl {
    return const String.fromEnvironment(
      'SUPABASE_URL',
      defaultValue: 'https://oxylrtaaiollsscloifm.supabase.co',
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
  String get supabaseAnonKey {
    return const String.fromEnvironment(
      'SUPABASE_ANON_KEY',
      defaultValue: 'sb_publishable_wB0xExtIAKHl1BvIxvR-hA_E0nldSwp',
    );
  }
}
