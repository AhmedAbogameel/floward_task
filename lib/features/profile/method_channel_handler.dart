import 'package:flutter/services.dart';

class ProfileMethodChannelHandler {
  final MethodChannel _channel = MethodChannel('profile_view_channel');

  void init({
    required void Function(String name, String email, String imageUrl)
        onSubmitted,
    required void Function() onProfileViewAppeared,
    required void Function() onProfileViewDisappeared,
  }) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == "onSubmit") {
        final data = Map<String, dynamic>.from(call.arguments);
        final name = data['name'];
        final email = data['email'];
        final imageUrl = data['imageUrl'];
        onSubmitted(name, email, imageUrl);
      } else if (call.method == 'profileViewAppeared') {
        onProfileViewAppeared();
      } else if (call.method == 'profileViewDisappeared') {
        onProfileViewDisappeared();
      }
    });
  }

  Future<void> sendFeedback({
    required String message,
  }) async {
    await _channel.invokeMethod('feedback', {
      'title': "Feedback",
      'message': message,
    });
  }
}
