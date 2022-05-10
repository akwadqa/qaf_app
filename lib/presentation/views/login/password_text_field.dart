import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qaf/presentation/bloc/login/login_cubit.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({Key? key}) : super(key: key);

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = false;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: _obscureText,
      decoration: InputDecoration(
          hintText: 'Password',
          suffixIcon: IconButton(onPressed: () => setState(() => _obscureText = !_obscureText), icon: const Icon(Icons.lock_open_outlined)),
      ),
      validator: context.read<LoginCubit>().validator(context),
      onSaved: context.read<LoginCubit>().onSavedPassword,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: TextInputAction.done,
    );
  }
}
