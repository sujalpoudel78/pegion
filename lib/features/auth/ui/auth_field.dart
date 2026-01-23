import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? errorMessage;
  final bool obscure;
  final TextInputAction? textInputAction;
  final ValueChanged? onSubmitted;
  final List<String>? autofillHints;

  const AuthField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscure = false,
    this.errorMessage,
    this.textInputAction,
    this.onSubmitted,
    this.autofillHints,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorMessage != null && errorMessage!.isNotEmpty;

    return TextField(
      controller: controller,
      obscureText: obscure,
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hint: Text(
          hintText,
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
        ),
        hintStyle: Theme.of(context).textTheme.bodySmall,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: hasError
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.surfaceDim,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: hasError
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.surfaceDim,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(
            color: hasError
                ? Theme.of(context).colorScheme.error
                : Theme.of(context).colorScheme.surfaceDim,
          ),
        ),
      ),
    );
  }
}
