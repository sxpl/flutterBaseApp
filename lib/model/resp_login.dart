import 'package:json_annotation/json_annotation.dart';
import 'package:my_app/model/user.dart';

part 'resp_login.g.dart';

@JsonSerializable(explicitToJson: true)
class RespLogin {
  String? token;
  User? user;

  RespLogin({this.token, this.user});

  factory RespLogin.fromJson(Map<String, dynamic> json) => _$RespLoginFromJson(json);

  Map<String, dynamic> toJson() => _$RespLoginToJson(this);

  @override
  String toString() {
    return 'RespLogin{token: $token, user: $user}';
  }
}
