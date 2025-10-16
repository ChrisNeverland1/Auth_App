import 'package:firebase_auth/firebase_auth.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();


  Future<String?> signIn({
    required String email,
    required String password,
}) async {
    try {
      await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }

  Future<String?> register ({
    required String email,
    required String password,
}) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
      );

      await result.user?.sendEmailVerification();
      return null;
    } on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }
  
  Future<void> singOut() async {
    await _auth.signOut();
  }
  
  Future<String?> resetPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    }on FirebaseAuthException catch (e) {
      return _handleAuthException(e);
    }
  }

  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'walang nakitang tao';
      case 'wrong-password':
        return 'mali ang iyong ibinigay na password';
      case 'email-already-in-use':
        return 'mayroon ng nagmamay-ari sa iyong tagatanggap';
      case 'invalid-email':
        return 'ang sulatroniko na iyon binigay ay mali';
      case 'weak-password':
        return 'ang iyong password na ibinigay ay mahina';
      case 'operation-not-allowed':
        return 'hindi pwepwede ang iyong ginawa, pakiusap ang suporta ay iyong kontakin';
      case 'user-disabled':
        return 'ang tao na ito ay mayroong malubhang karamdaman';
      default:
        return'may nangyari kababalaghan. ikaw ay umulit muli';
    }
  }


}