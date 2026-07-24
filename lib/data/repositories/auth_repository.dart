import '../../models/login_request_model.dart';
import '../../models/signup_request_model.dart';
import '../../models/user_model.dart';

/// Abstraction over the auth data source. Swap [FakeAuthRepository] for a
/// real implementation (REST/Firebase/etc.) without touching the ViewModel.
abstract class AuthRepository {
  Future<UserModel> login(LoginRequestModel request);

  Future<UserModel> signup(SignupRequestModel request);
}

/// In-memory fake implementation so the app runs end-to-end with no backend.
/// Replace this with an http/dio/Firebase implementation later.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<UserModel> login(LoginRequestModel request) async {
    await Future.delayed(const Duration(milliseconds: 900));

    if (request.email.isEmpty || request.password.isEmpty) {
      throw Exception('Email and password are required');
    }
    if (!request.email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (request.password.length < 6) {
      throw Exception('Incorrect email or password');
    }

    return UserModel(
      id: 'fake-1',
      email: request.email,
      firstName: 'BaliQisSesan',
      lastName: 'BoluMuiz',
      phoneNumber: '+2348041941900',
    );
  }

  @override
  Future<UserModel> signup(SignupRequestModel request) async {
    await Future.delayed(const Duration(milliseconds: 900));

    if ([
      request.email,
      request.password,
      request.firstName,
      request.lastName,
      request.phoneNumber,
    ].any((e) => e.isEmpty)) {
      throw Exception('All fields are required');
    }
    if (!request.email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (request.password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    return UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: request.email,
      firstName: request.firstName,
      lastName: request.lastName,
      phoneNumber: request.phoneNumber,
    );
  }
}
