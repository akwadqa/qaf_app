import 'dart:io';

import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:auto_route/auto_route.dart';
import 'package:qaf/presentation/views/components/components.dart';

class ExpenseImageFormField extends FormField<XFile?> {
  ExpenseImageFormField(
      {super.key,
      super.onSaved,
      super.validator,
      required final BuildContext context,
      final bool readOnly = false,
      final String? url})
      : super(builder: (FormFieldState<XFile?> state) {
          return InkWell(
            onTap: readOnly && url != null
                ? () {
                    final imageProvider = Image.network(url).image;
                    showImageViewer(context, imageProvider);
                  }
                : () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return SimpleDialog(
                            title: const Text('Please Select'),
                            titleTextStyle: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 20.0),
                            contentPadding: const EdgeInsets.all(25.0),
                            children: [
                              _OptionButton(
                                  text: 'Take a photo',
                                  onPressed: () {
                                    _pickImage(ImageSource.camera,
                                        (image) => state.didChange(image));
                                    context.maybePop();
                                  }),
                              const Divider(),
                              _OptionButton(
                                  text: 'Upload photo from gallery',
                                  onPressed: () {
                                    _pickImage(ImageSource.gallery,
                                        (image) => state.didChange(image));
                                    context.maybePop();
                                  }),
                            ],
                          );
                        });
                  },
            child: Column(
              children: [
                SizedBox(
                  height: 130.0,
                  child: state.value != null
                      ? AppRoundedCorners(
                          child: Image.file(File(state.value!.path),
                              fit: BoxFit.cover))
                      : (readOnly || url != null
                          ? AppRoundedCorners(
                              child: Image.network(url!, fit: BoxFit.cover))
                          : Image.asset(AppConstants.attachment,
                              fit: BoxFit.contain)),
                ),
                if (!readOnly)
                  const Text('Attach File',
                      style: TextStyle(color: AppColors.blue, fontSize: 12.0)),
                if (state.hasError)
                  Text(state.errorText!,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                          fontSize: 12.0))
              ],
            ),
          );
        });

  static Future<void> _pickImage(
      ImageSource imageSource, void Function(XFile?) onImageSelected) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: imageSource);
    if (image != null) {
      onImageSelected(image);
    }
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.text,
    required this.onPressed,
  });

  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(text,
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontSize: 16.0))));
  }
}
