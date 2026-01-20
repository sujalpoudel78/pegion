import 'package:flutter/material.dart';

class authButtonFilled extends StatelessWidget {
  final bool isLoading;
  final String? text;
  final VoidCallback? onPressed;

  const authButtonFilled({
    super.key,
    required this.onPressed,
    required this.text,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primary,
        shape: const StadiumBorder(),
      ),
      // onPressed: isLoading ? null : login,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 21, horizontal: 0),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 21,
                  width: 21,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  text!,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
        ),
      ),
    );
  }
}
