import 'package:dartz/dartz.dart';
import 'package:netflix/data/auth/models/sigin_req_params.dart';
import 'package:netflix/data/auth/models/signup_req_params.dart';

abstract class AuthRepository {

  Future<Either> signUp(SignupReqParams params);
  Future<Either> signin(SigninReqParams params);
  Future<bool> isLoggedIn();
}
