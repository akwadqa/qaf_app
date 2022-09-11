import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/bloc/login/login_cubit.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({Key? key, this.validator, this.onSaved}) : super(key: key);
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _obscureText,
      decoration: InputDecoration(
          hintText: 'Password',
          suffixIcon: IconButton(onPressed: () => setState(() => _obscureText = !_obscureText), icon: const Icon(Icons.lock_open_outlined)),
      ),
      validator: widget.validator,
      onSaved: widget.onSaved,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: TextInputAction.done,
    );
  }
}
