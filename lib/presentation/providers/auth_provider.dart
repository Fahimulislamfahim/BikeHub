import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/auth_usecase.dart';
import '../../data/repositories/user_repository.dart';

final authUseCaseProvider = Provider<AuthUseCase>((ref) {
  final repo = UserRepository();
  return AuthUseCase(repo);
});

final authStateProvider = AsyncNotifierProvider<AuthNotifier, User?>(() => AuthNotifier());

class AuthNotifier extends AsyncNotifier<User?> {
  @override
  FutureOr<User?> build() async {
    final useCase = ref.read(authUseCaseProvider);
    await useCase.ensureAdminExists();
    return null; // Not logged in initially
  }

  Future<bool> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
       final useCase = ref.read(authUseCaseProvider);
       final user = await useCase.login(email, password);
       if (user != null) {
          state = AsyncValue.data(user);
          return true;
       } else {
          state = const AsyncValue.data(null);
          return false;
       }
    } catch(e, st) {
       state = AsyncValue.error(e, st);
       return false;
    }
  }

  void logout() {
    state = const AsyncValue.data(null);
  }
}
