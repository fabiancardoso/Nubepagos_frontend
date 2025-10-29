import '../repositories/google_auth_repository.dart';

class GoogleSignOutUseCase {
  final GoogleAuthRepository repository;
  GoogleSignOutUseCase(this.repository);
  Future<bool> call()async{
    return await repository.signOut();
  }
}
