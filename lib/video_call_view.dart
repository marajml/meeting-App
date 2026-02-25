import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jitsivideocall/video_call_controller.dart';


class VideoCallView extends GetView<VideoCallController> {
  final roomController = TextEditingController();
  final nameController = TextEditingController();

  VideoCallView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Call")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "user name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: roomController,
              decoration: const InputDecoration(
                labelText: "Room Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.joinMeeting(
                  roomController.text,
                  nameController.text,
                );
              },
              child: const Text("Join Meeting"),
            ),
          ],
        ),
      ),
    );
  }
}