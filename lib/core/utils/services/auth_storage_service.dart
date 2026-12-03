import 'package:injectable/injectable.dart';

import '../database/shared_pref_helper.dart';
import '../database/shared_pref_keys.dart';

@Injectable()
class AuthStorageService {
  Future<void> storeJwtToken(String token) async {
    await SharedPrefHelper.setSecuredString(
      key: SharedPrefKeys.jwtToken,
      value: token,
    );
  }

  /// يمسح JWT فقط دون إتلاف جلسة Firebase (مهم للزائر).
  Future<void> clearJwtToken() async {
    await SharedPrefHelper.removeData(key: SharedPrefKeys.jwtToken);
  }

  static Future<String?> getJwtToken() async {
    return await SharedPrefHelper.getSecuredString(
      key: SharedPrefKeys.jwtToken,
    );
  }
}
