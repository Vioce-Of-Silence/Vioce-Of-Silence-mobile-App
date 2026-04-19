import 'package:flutter/material.dart';
import '../resources/assets_manager.dart';
import '../resources/color_manager.dart';
import '../resources/font_wieght_helper.dart';
import '../resources/styles_manager.dart';
import '../resources/values_manager.dart';

class BuildTextField extends StatefulWidget {
  const BuildTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.nextFocus,
    this.label,
    this.hint,
    this.isObscured = false,
    this.iconData,
    this.textInputType = TextInputType.text,
    this.backgroundColor,
    this.hintTextStyle,
    this.labelTextStyle,
    this.cursorColor,
    this.readOnly = false,
    this.validation,
    this.onTap,
    this.maxLines,
    this.prefixIcon,
    this.borderBackgroundColor,
    this.suffixIcon,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final bool isObscured;
  final String? label;
  final String? hint;
  final TextInputType textInputType;
  final IconData? iconData;
  final Color? backgroundColor;
  final Color? borderBackgroundColor;
  final TextStyle? hintTextStyle;
  final TextStyle? labelTextStyle;
  final Color? cursorColor;
  final bool readOnly;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validation;
  final void Function()? onTap;

  @override
  State<BuildTextField> createState() => _BuildTextFieldState();
}

class _BuildTextFieldState extends State<BuildTextField> {
  late bool hidden = widget.isObscured;
  String? errorText;

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        widget.label != null
            ? Padding(
          padding: const EdgeInsets.only(top: AppPadding.p2),
          child: Text(
            widget.label!,
            style: widget.labelTextStyle ??
                getMediumStyle(color: ColorManager.white)
                    .copyWith(fontSize: FontSizeF.s18),
          ),
        )
            : const SizedBox(),

        /// TextField Container
        Container(
          margin: const EdgeInsets.only(top: AppMargin.m5),
          decoration: BoxDecoration(
            color: widget.backgroundColor ??
                ColorManager.grey.withOpacity(.15),
            borderRadius: BorderRadius.circular(AppSize.s8),
            border: Border.all(
              color: hasError
                  ? Colors.red
                  : widget.borderBackgroundColor ??
                  ColorManager.transparent,
              width: 1.5,
            ),
          ),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: TextFormField(
            maxLines: widget.maxLines ?? 1,
            controller: widget.controller,
            focusNode: widget.focusNode,
            readOnly: widget.readOnly,
            style: getMediumStyle(color: ColorManager.black)
                .copyWith(fontSize: FontSizeF.s18),
            obscureText: hidden,
            keyboardType: widget.textInputType,
            obscuringCharacter: '*',
            cursorColor: widget.cursorColor ?? ColorManager.black,
            onTap: widget.onTap,
            // onEditingComplete: () {
            //   widget.focusNode?.unfocus();
            //   if (widget.nextFocus != null) {
            //     FocusScope.of(context)
            //         .requestFocus(widget.nextFocus);
            //   }
            // },
            onFieldSubmitted: (_){
              widget.focusNode?.unfocus();
              if (widget.nextFocus != null) {
                FocusScope.of(context)
                    .requestFocus(widget.nextFocus);
              }else{
                widget.focusNode?.unfocus();
              }
            },
            textInputAction: widget.nextFocus == null
                ? TextInputAction.done
                : TextInputAction.next,

            /// VALIDATION
            validator: (value) {
              final result = widget.validation?.call(value);
              setState(() {
                errorText = result;
              });
              return result;
            },

            decoration: InputDecoration(
              contentPadding:
              const EdgeInsets.all(AppPadding.p12),
              hintText: widget.hint,
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.isObscured
                  ? IconButton(
                onPressed: () {
                  setState(() {
                    hidden = !hidden;
                  });
                },
                iconSize: AppSize.s24,
                splashRadius: AppSize.s1,
                color: widget.cursorColor,
                icon: Icon(
                  hidden
                      ? Icons.visibility_off_outlined
                      : Icons.remove_red_eye_rounded,
                ),
              )
                  : widget.suffixIcon,
              hintStyle: widget.hintTextStyle ??
                  getRegularStyle(color: ColorManager.grey)
                      .copyWith(fontSize: 18),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorStyle: const TextStyle(
                height: 0,
                fontSize: 0,
              ),
            ),
          ),
        ),

        /// Error Text
        hasError
            ? Padding(
          padding: const EdgeInsets.only(
            top: AppPadding.p8,
            left: AppPadding.p8,
          ),
          child: Text(
            errorText!,
            style: getRegularStyle(color: Colors.red)
                .copyWith(fontSize: 14),
          ),
        )
            : const SizedBox(),
      ],
    );
  }
}
