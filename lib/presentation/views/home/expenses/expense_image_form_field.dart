import 'dart:io';

import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:qaf/global/app_constants.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:auto_route/auto_route.dart';

class ExpenseImageFormField extends FormField<XFile?> {
  ExpenseImageFormField({Key? key,
    final void Function(XFile?)? onSaved,
    final String? Function(XFile?)? validator,
    required final BuildContext context,
    final bool readOnly = false,
    final String? url
  }) : super(
    onSaved: onSaved,
      validator: validator,
      key: key,
    builder: (FormFieldState<XFile?> state){
      return InkWell(
        onTap: readOnly ? (){
          final imageProvider = Image.network(url!).image;
          showImageViewer(context, imageProvider);
        } : (){
          showDialog(
              context: context,
              builder: (BuildContext context){
                return SimpleDialog(
                  title: const Text('Please Select'),
                  titleTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20.0),
                  contentPadding: const EdgeInsets.all(25.0),
                  children: [
                    _OptionButton(text: 'Take a photo', onPressed: () {
                      _pickImage(ImageSource.camera, (image) => state.didChange(image));
                      context.popRoute();
                    }),
                    const Divider(),
                    _OptionButton(text: 'Upload photo from gallery', onPressed: () {
                      _pickImage(ImageSource.gallery, (image) => state.didChange(image));
                      context.popRoute();
                    }),
                  ],
                );
              }
          );
        },
        child: Column(
          children: [
            SizedBox(
              height: 130.0,
              child: state.value != null ? _RoundedCorners(
                  child: Image.file(File(state.value!.path), fit: BoxFit.cover)) : (readOnly ? _RoundedCorners(child: Image.network(url!, fit: BoxFit.cover)) : Image.asset(AppConstants.attachment, fit: BoxFit.cover)),
            ),
            if(!readOnly) const Text('Attach File', style: TextStyle(color: AppColors.blue, fontSize: 12.0)),
            if(state.hasError) Text(state.errorText!, style: TextStyle(color: Theme.of(context).errorColor, fontSize: 12.0))
          ],
        ),
      );
    }
  );


  static Future<void> _pickImage(ImageSource imageSource, void Function(XFile?) onImageSelected) async {
    final ImagePicker _picker = ImagePicker();
    final XFile? image = await _picker.pickImage(source: imageSource);
    if(image != null){
      onImageSelected(image);
    }
  }
}


class _OptionButton extends StatelessWidget {
  const _OptionButton({
    Key? key, required this.text, required this.onPressed,
  }) : super(key: key);

  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onPressed, child: Align(alignment: AlignmentDirectional.centerStart, child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.black, fontSize: 16.0))));
  }
}

class _RoundedCorners extends StatelessWidget {
  const _RoundedCorners({Key? key, required this.child}) : super(key: key);
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(5.0)),
      child: child,
    );
  }
}

