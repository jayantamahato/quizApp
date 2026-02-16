import '../../../../core/app_result/result.dart';
import '../../../../core/network/endpoint.dart';
import '../../../../core/network/http_client.dart';
import '../models/users_model.dart';

class UsersRepository {
  final HttpClient client;
  UsersRepository({required this.client});

  Future<AppResult<UsersModel>> getAllUsers() async {
    return client.request(
      endpoint: Endpoints.users,
      method: Method.get,
      fromJson: UsersModel.fromJson,
    );
  }
}
