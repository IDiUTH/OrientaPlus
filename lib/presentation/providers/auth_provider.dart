import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:orienta_plus/data/datasources/models/repositories/auth_repository.dart';
import 'package:orienta_plus/data/datasources/models/repositories/auth_repository_impl.dart';



final firebaseAuthProvider = Provider<FirebaseAuth>((ref) {
  return FirebaseAuth.instance;
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final firebaseAuth = ref.watch(firebaseAuthProvider);
  return AuthRepositoryImpl(firebaseAuth);
});

final authStateChangesProvider = StreamProvider<User?>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges();
});

class AuthNotifier extends StateNotifier<AsyncValue<void>> {
  AuthNotifier(this._repository) : super(const AsyncData(null));

  final AuthRepository _repository;

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();

    try {
      await _repository.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      state = const AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

Future<void> signUp({
  required String name,
  required String email,
  required String password,
}) async {
  state = const AsyncLoading();

  try {
    await _repository.createUserWithEmailAndPassword(
      name: name.trim(),
      email: email.trim(),
      password: password.trim(),
    );
    state = const AsyncData(null);
  } catch (e, stackTrace) {
    state = AsyncError(e, stackTrace);
  }
}

  Future<void> signOut() async {
    state = const AsyncLoading();

    try {
      await _repository.signOut();
      state = const AsyncData(null);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<void>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});