import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:netflix/core/constant/api_url.dart';
import 'package:netflix/core/network/dio_client.dart';
import 'package:netflix/data/auth/models/sigin_req_params.dart';
import 'package:netflix/data/auth/models/signup_req_params.dart';
import 'package:netflix/service_locator.dart';

abstract class AuthService {
  Future<Either<String, dynamic>> signup(SignupReqParams params);
  Future<Either<String, dynamic>> signin(SigninReqParams params);
}

class AuthApiServiceImpl extends AuthService {
  @override
  Future<Either<String, dynamic>> signup(SignupReqParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.signup,
        data: params.toMap(),
      );

      if (response.data != null) {
        return Right(response.data);
      } else {
        return Left("Empty response from server");
      }
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ?? e.message;
      return Left(message);
    }
  }  

  @override
  Future<Either<String, dynamic>> signin(SigninReqParams params) async {
    try {
      var response = await sl<DioClient>().post(
        ApiUrl.signin,
        data: params.toJson(),
      );

      log(response.data);

      if (response.data != null) {
        return Right(response.data);
      } else {
        return Left("Empty response from server");
      }
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ?? e.message;
      return Left(message);
    }
  }
}
