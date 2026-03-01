import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';
import 'package:video_conference_app/services/auth_service.dart';

import 'firestore_methods.dart';

class JitsiMeetMethods{

  final AuthService authService = AuthService();

  Future<void> meetingMethod({
    required String roomName,
    required bool isVideoMuted,
    required bool isAudioMuted,
    String userName = '',
}) async {
    String name;
    if(userName.isEmpty){
      name = authService.user.displayName!;
    }else{
      name = userName;
    }
    var jitsiMeet = JitsiMeet();
    var options = JitsiMeetConferenceOptions(
      serverURL: "https://8x8.vc",
      room: 'vpaas-magic-cookie-f7718e5102794107b99fed37a7106c9d/$roomName',
      configOverrides: {
        "startWithAudioMuted": isAudioMuted,
        "startWithVideoMuted": isVideoMuted,
      },
      featureFlags: {
        "unsaferoomwarning.enabled": false,
        "welcomepage.enabled": false,
        "invite.enabled": false,
      },
      userInfo: JitsiMeetUserInfo(
          displayName: name,
          email: authService.user.email,
          avatar: authService.user.photoURL
      ),

    );
    await FireStoreMethods().addMeetingToHistory(roomName: roomName);
    await jitsiMeet.join(options);
  }
}