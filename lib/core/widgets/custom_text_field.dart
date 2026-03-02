import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class CustomTextField extends StatelessWidget {
  const CustomTextField({
    this.controller,
    this.label,
    this.hint,
    this.inputType,
    this.textInputAction,
    this.obscureText = false,
    this.readOnly = false,
    this.autoFocus = false,
    this.maxLines = 1,
    this.focusNode,
    this.errorStyle,
    this.labelStyle,
    this.validator,
    this.onValueChanged,
    this.onSubmitted,
    this.onTapOutside,
    this.preventSpaces = false,
    this.prefix,
    this.suffix,
    this.initialValue,
    this.iconSize = 20,
    this.onTap,
    this.enableInteractiveSelection,
    this.scrollPadding = const EdgeInsets.all(20.0),
    this.enabled,
    super.key,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final TextInputType? inputType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool readOnly;
  final bool autoFocus;
  final int? maxLines;
  final FocusNode? focusNode;
  final TextStyle? errorStyle;
  final TextStyle? labelStyle;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onValueChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTapOutside;
  final bool preventSpaces;
  final Widget? prefix;
  final Widget? suffix;
  final String? initialValue;
  final double iconSize;
  final VoidCallback? onTap;
  final bool? enableInteractiveSelection;
  final EdgeInsets scrollPadding;
  final bool? enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      initialValue: initialValue,
      scrollPadding: scrollPadding,
      enabled: enabled,
      onTap: onTap,
      readOnly: readOnly,
      focusNode: focusNode,
      controller: controller,
      maxLines: maxLines,
      autofocus: autoFocus,
      onTapOutside: onTapOutside != null ? (_) => onTapOutside!() : null,
      style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.onSurface),
      keyboardType: inputType,
      textInputAction: textInputAction,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      cursorRadius: const Radius.circular(500),
      onChanged: onValueChanged,
      obscureText: obscureText,
      validator: validator,
      onTapUpOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      onFieldSubmitted: onSubmitted,
      inputFormatters: preventSpaces ? [FilteringTextInputFormatter.deny(RegExp(r'\s'))] : null,
      enableInteractiveSelection: enableInteractiveSelection,
      decoration: InputDecoration(

        labelText: label,
        labelStyle: labelStyle,
        hintText: hint,
        errorStyle: errorStyle,
      ),
    );
  }
}
