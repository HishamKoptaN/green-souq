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
      defaultValue:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1xamh4cnRtb3Bhb2tsZGx5cXlrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTY3NjY1NzUsImV4cCI6MjExMjM0MjU3NX0.AVd-REJkhGZjywbYg1hElhe-5_-atjBqn-syNZsq-Zk',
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
