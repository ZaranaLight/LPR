import 'package:lpr_driver/lpr_driver.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.hintText,
    this.controller,
    this.textInputType,
    this.textInputAction,
    this.error,
    this.onChanged,
    this.onTap,
    this.maxLength,
    this.maxLine = 1,
    this.minLine = 1,
    this.inputFormatters,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.textCapitalization = TextCapitalization.none,
    this.showMandatoryIcon = false,
    this.readOnly = false,
    this.isMandatory = false,
    this.headerColor,
    this.onSuffixTap,
    this.isDense,
    this.header,
    this.maxWidth,
    this.fillColor,
    this.customBorder,
    this.customPadding,
  });

  final String? hintText;
  final double? maxWidth;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final String? error;
  final int? maxLength;
  final int? maxLine;
  final int? minLine;
  final List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool obscureText;
  final TextCapitalization textCapitalization;
  final bool showMandatoryIcon;
  final bool readOnly;
  final bool isMandatory;
  final Color? headerColor;
  final bool? isDense;
  final String? header;
  final Color? fillColor;
  final InputBorder? customBorder;
  final EdgeInsets? customPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        if (header != null)
          Padding(
            padding: EdgeInsets.only(bottom: 10.ph),
            child: Text(
              header ?? "",
              style: styleW500S16.copyWith(
                color: headerColor ?? ColorRes.black2,
              ),
            ),
          ),

        TextField(
          style: styleW600S14,
          controller: controller,
          onTapOutside: (e) => hideKeyboard(context: context),
          keyboardType: textInputType,
          textInputAction: textInputAction ?? TextInputAction.next,
          onChanged: onChanged,
          onTap: onTap,
          maxLength: maxLength,
          textCapitalization: textCapitalization,
          maxLines: obscureText ? 1 : maxLine,
          minLines: minLine ?? 1,
          obscureText: obscureText,
          obscuringCharacter: "*",
          readOnly: readOnly,
          inputFormatters: inputFormatters,
          buildCounter:
              (
                BuildContext context, {
                required int currentLength,
                required int? maxLength,
                required bool isFocused,
              }) {
                return SizedBox();
              },
          decoration: InputDecoration(
            hintText: hintText,
            fillColor: fillColor ?? ColorRes.white,
            isDense: isDense ?? false,
            filled: true,
            hintStyle: styleW400S16.copyWith(
              color: (error ?? '').isNotEmpty
                  ? ColorRes.red
                  : ColorRes.black.withValues(alpha: 0.3),
            ),
            contentPadding:
                customPadding ??
                EdgeInsets.only(
                  left: 12.pw,
                  right: 12.pw,
                  top: 10.pw,
                  bottom: 8.pw,
                ),
            border: customBorder ?? inputBorder(),
            focusedBorder: (customBorder ?? inputBorder()).copyWith(
              borderSide: BorderSide(color: ColorRes.primary2),
            ),

            disabledBorder: customBorder ?? inputBorder(),
            errorBorder: customBorder ?? inputBorder(),
            focusedErrorBorder: customBorder ?? inputBorder(),
            enabledBorder: customBorder ?? inputBorder(),
            prefixIcon: prefixIcon,
            suffixIconConstraints: BoxConstraints(
              maxWidth: maxWidth ?? 44,
              maxHeight: 40,
            ),
            suffixIcon: InkWell(
              onTap: onSuffixTap,
              borderRadius: BorderRadius.circular(40.pw),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 4.pw),
                  child: suffixIcon,
                ),
              ),
            ),
          ),
        ),
        ErrorText(error: error, topPadding: 4.ph),
      ],
    );
  }

  InputBorder inputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.pw),
      borderSide: BorderSide(
        color: (error ?? '').isNotEmpty ? ColorRes.red : ColorRes.lightGray,
      ),
    );
  }
}
