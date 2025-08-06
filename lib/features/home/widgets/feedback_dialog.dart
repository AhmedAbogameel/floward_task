part of '../view.dart';

class _FeedbackSheet extends StatefulWidget {
  const _FeedbackSheet({super.key, required this.cubit});

  final HomeCubit cubit;

  Future<void> show() async {
    return AppSheet.show(child: this);
  }

  @override
  State<_FeedbackSheet> createState() => _FeedbackSheetState();
}

class _FeedbackSheetState extends State<_FeedbackSheet> {
  String? message;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: 'Message',
          hint: 'Type your message here',
          maxLines: 5,
          onChanged: (v) => message = v,
        ),
        SizedBox(height: 24),
        AppButton(
          title: 'Submit',
          onTap: () async {
            if (message?.trim().isEmpty ?? true) {
              return;
            }
            widget.cubit.feedbackMessage = message!;
            showSnackBar('Feedback Sent Successfully');
            RouteUtils.pop();
          },
        ),
      ],
    );
  }
}
