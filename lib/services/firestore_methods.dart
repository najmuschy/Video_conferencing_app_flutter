import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:video_conference_app/services/auth_service.dart';
import 'package:video_conference_app/widgets/show_snackbar.dart';

class FireStoreMethods {
  final AuthService authService = AuthService();
  final FirebaseFirestore fireBaseFirestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot<Map<String, dynamic>>>  get meetingsHistory =>
      fireBaseFirestore
          .collection('users')
          .doc(authService.user.uid)
          .collection('meetings')
          .snapshots();
  Future<void> addMeetingToHistory({required String roomName}) async {
    try {
      await fireBaseFirestore
          .collection('users')
          .doc(authService.user.uid)
          .collection('meetings')
          .add({'roomName': roomName, 'createdAt': DateTime.now()});
    } catch (e) {
      print(e.toString());
    }
  }
}
