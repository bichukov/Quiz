import 'package:firebase_auth/firebase_auth.dart';
abstract interface class AuthService {
  bool get isAuthenticated;

  User? get currentUser;

  Stream<User?> get userStream;
  Stream<bool> get authStatusChanged;

  Future<void> signInWithEmailAndPassword(String email, String password);
  Future<void> registerWithEmailAndPassword(String email, String password);

  Future<void> signOut();
}

final class AuthServiceImpl implements AuthService {
  final FirebaseAuth _firebaseAuth;

  const AuthServiceImpl({required FirebaseAuth firebaseAuth})
      : _firebaseAuth =firebaseAuth ;

  @override
  // TODO: implement userStream
  Stream<User?> get userStream => _firebaseAuth.userChanges();


  @override
  Stream<bool> get authStatusChanged => userStream.map((e) => e != null);

  @override
  // TODO: implement currentUser
  User? get currentUser => _firebaseAuth.currentUser;

  @override
  // TODO: implement isAuthenticated
  bool get isAuthenticated => currentUser != null;

  @override
  Future<void> registerWithEmailAndPassword(String email, String password) {
    // TODO: implement registerWithEmailAndPassword
   return _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<void> signInWithEmailAndPassword(String email, String password) {
return _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<void> signOut() {
    // TODO: implement signOut
  return _firebaseAuth.signOut();
  }


}