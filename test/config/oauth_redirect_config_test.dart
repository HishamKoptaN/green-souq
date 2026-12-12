import 'package:flutter_test/flutter_test.dart';
import 'package:green/config/env.dart';
import 'package:green/config/envs/dev_env.dart';
import 'package:green/config/envs/prod_env.dart';

void main() {
  test('dev uses the dev hosted web app as the OAuth redirect target', () {
    final Env env = DevEnv();

    expect(env.oauthRedirectUrl, 'https://greensoouq-dev.web.app/');
    expect(env.clientId, contains('732725114509-'));
  });

  test('prod uses the production web app as the OAuth redirect target', () {
    final Env env = ProdEnv();

    expect(env.oauthRedirectUrl, 'https://green-soouq.web.app/');
    expect(env.clientId, contains('414244773229-'));
  });

  test('redirect targets are valid HTTPS URLs for both environments', () {
    for (final env in <Env>[DevEnv(), ProdEnv()]) {
      final uri = Uri.parse(env.oauthRedirectUrl);
      expect(uri.scheme, 'https');
      expect(uri.host, isNotEmpty);
      expect(uri.path, '/');
    }
  });
}
