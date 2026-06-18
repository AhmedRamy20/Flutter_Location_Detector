import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:location_detector_app/buiseness%20logic/cubit/phone/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  String? verificationId;

  //? phone auth methods
  Future<void> submitPhoneNumber(String phoneNumber) async {
    emit(AuthLoading());

    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: '+2$phoneNumber',
      timeout: const Duration(seconds: 10),

      verificationCompleted: (credential) async {
        await signInWithCredential(credential);
      },

      verificationFailed: (error) {
        emit(AuthError(message: error.message ?? error.toString()));
      },

      codeSent: (verificationId, resendToken) {
        this.verificationId = verificationId;

        emit(AuthPhoneCodeSent());
      },

      codeAutoRetrievalTimeout: (verificationId) {
        this.verificationId = verificationId;
      },
    );
  }

  Future<void> submitOtp(String otp) async {
    if (verificationId == null) {
      emit(AuthError(message: "Verification id is null"));
      return;
    }

    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId!,
      smsCode: otp,
    );

    await signInWithCredential(credential);
  }

  //? google auth method
  Future<void> signInWithGoogle() async {
    try {
      emit(AuthLoading());

      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      final GoogleSignInAccount account = await googleSignIn.authenticate();

      final authentication = account.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: authentication.idToken,
      );

      await signInWithCredential(credential);
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> signInWithCredential(AuthCredential credential) async {
    try {
      await _firebaseAuth.signInWithCredential(credential);

      emit(AuthAuthenticated());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: e.message ?? e.toString()));
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();

      await GoogleSignIn.instance.signOut();

      emit(AuthLoggedOut());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }
}
