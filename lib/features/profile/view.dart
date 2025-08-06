import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../widgets/app_text.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return UiKitView(
        viewType: 'ProfileView',
        creationParamsCodec: StandardMessageCodec(),
      );
    } else {
      return const Center(
        child: AppText(
          title: 'Not supported on this platform',
        ),
      );
    }
  }
}
