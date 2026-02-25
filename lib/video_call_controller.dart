import 'package:get/get.dart';
import 'package:jitsi_meet_flutter_sdk/jitsi_meet_flutter_sdk.dart';

class VideoCallController extends GetxController {
  final jitsiMeet = JitsiMeet();

  RxBool isMicOn = true.obs;
  RxBool isCameraOn = true.obs;

  void joinMeeting(String roomName, String userName) async {
    var options = JitsiMeetConferenceOptions(
      serverURL: "https://meet.jit.si",
      room: roomName,
      configOverrides: {
        "startWithAudioMuted": !isMicOn.value,
        "startWithVideoMuted": !isCameraOn.value,
      },
      userInfo: JitsiMeetUserInfo(
        displayName: userName,
      ),
    );

    await jitsiMeet.join(options);
  }

  void leaveMeeting() async {
    await jitsiMeet.hangUp();
  }
}