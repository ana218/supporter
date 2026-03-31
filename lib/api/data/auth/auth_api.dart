import '../../../public/helpers/dio_helper.dart';
import '../../../models/user/user_model.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class AuthApi {
  Future<ApiResult<UserModel>> login({
    required String email,
    required String password,
  }) async {
    return PubApiFun.callApi<UserModel>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.login,
        body: {"userName": email, "password": password},
      ),
      returnJson: (json) => UserModel.fromJson((json as List).first),
    );
  }
}
