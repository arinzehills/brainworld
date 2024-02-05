// import 'package:jitsi_meet/feature_flag/feature_flag.dart';
// import 'package:jitsi_meet/jitsi_meet.dart';
// import 'package:jitsi_meet_v1/jitsi_meet.dart';

import 'package:jitsi_meet_wrapper/jitsi_meet_wrapper.dart';

class JitsiMeetMethods {
  void createMeeting({
    required String roomName,
    required bool isAudioMuted,
    required bool isVideoMuted,
    String? username,
  }) async {
    try {
      String name;
      if (username == null) {
        name = 'Brainworld';
      } else {
        name = username;
      }

      var options = JitsiMeetingOptions(
        roomNameOrUrl: roomName,
        subject: 'Class room',
        userDisplayName: name,
        serverUrl: 'https://conference.facil.services',
        // userEmail: _authMethods.user.email,
        // userAvatarUrl: _authMethods.user.photoURL,
        isAudioMuted: isAudioMuted,
        isVideoMuted: isVideoMuted,
        // room: roomName
      );

      await JitsiMeetWrapper.joinMeeting(options: options);
    } catch (error) {
      print("error: $error");
    }
  }
}
