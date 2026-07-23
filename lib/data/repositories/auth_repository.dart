import '../../models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login({required String email, required String password});

  Future<UserModel> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
  });
}


///Assignment From Mr Eto: Replace this with an http/dio implementation.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<UserModel> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 900));

    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }
    if (!email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (password.length < 6) {
      throw Exception('Incorrect email or password');
    }

    return UserModel(
      email: email,
      firstName: 'Eto',
      lastName: 'David',
      phoneNumber: '08039907187',
    );
  }

  @override
  Future<UserModel> signup({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
  }) async {
    await Future.delayed(const Duration(milliseconds: 900));

    if ([email, password, firstName, lastName, phoneNumber].any((e) => e.isEmpty)) {
      throw Exception('All fields are required');
    }
    if (!email.contains('@')) {
      throw Exception('Please enter a valid email address');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    return UserModel(
      email: email,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
    );
  }
}
