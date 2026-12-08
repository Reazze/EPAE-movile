import 'user_model.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.accessToken,
    required this.user,
    this.refreshToken,
    this.deviceJustBound = false,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final data =
        json['data'] is Map<String, dynamic> ? json['data'] as Map<String, dynamic> : json;

    return LoginResponseModel(
      accessToken: data['access_token'] as String,
      refreshToken: data['refresh_token'] as String?,
      user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
      deviceJustBound: data['device_just_bound'] == true,
    );
  }

  final String accessToken;
  final String? refreshToken;
  final UserModel user;
  final bool deviceJustBound;
}