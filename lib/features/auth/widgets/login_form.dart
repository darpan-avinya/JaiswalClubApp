import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../models/otp_info.dart';

/// Step 1 of login: the mobile number.
class MobileForm extends StatefulWidget {
  const MobileForm({
    super.key,
    required this.isLoading,
    required this.onSubmit,
    required this.onGuest,
  });

  final bool isLoading;
  final ValueChanged<String> onSubmit;
  final VoidCallback onGuest;

  @override
  State<MobileForm> createState() => _MobileFormState();
}

class _MobileFormState extends State<MobileForm> {
  final _formKey = GlobalKey<FormState>();
  final _mobile = TextEditingController();

  @override
  void dispose() {
    _mobile.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit(_mobile.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide.none,
    );
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.enterMobileTitle, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            l.otpOnWhatsApp,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _mobile,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            enabled: !widget.isLoading,
            style: theme.textTheme.titleLarge?.copyWith(letterSpacing: 1),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(AppConstants.mobileLength),
            ],
            onFieldSubmitted: (_) => _submit(),
            // Indian mobile numbers are 10 digits and start with 6 to 9.
            validator: (value) => RegExp(r'^[6-9]\d{9}$').hasMatch(value ?? '')
                ? null
                : l.invalidMobile,
            decoration: InputDecoration(
              hintText: l.mobileNumber,
              fillColor: colors.primary.withValues(alpha: 0.06),
              border: border,
              enabledBorder: border,
              disabledBorder: border,
              focusedBorder: border.copyWith(
                borderSide: BorderSide(color: colors.primary, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
              prefixIcon: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 12, 0),
                child: Text(
                  '+91',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.primary,
                  ),
                ),
              ),
              prefixIconConstraints: const BoxConstraints(),
            ),
          ),
          const SizedBox(height: 20),
          // Enabled once every digit is in.
          ValueListenableBuilder(
            valueListenable: _mobile,
            builder: (context, typed, _) => AppButton(
              label: l.sendOtp,
              isLoading: widget.isLoading,
              onPressed: typed.text.length == AppConstants.mobileLength
                  ? _submit
                  : null,
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: widget.isLoading ? null : widget.onGuest,
            child: Text(l.continueAsGuest),
          ),
        ],
      ),
    );
  }
}

/// Step 2 of login: the OTP, with resend and change-number actions.
class OtpForm extends StatefulWidget {
  const OtpForm({
    super.key,
    required this.mobile,
    required this.info,
    required this.isLoading,
    required this.onSubmit,
    required this.onResend,
    required this.onChangeNumber,
  });

  final String mobile;
  final OtpInfo info;
  final bool isLoading;
  final ValueChanged<String> onSubmit;
  final VoidCallback onResend;
  final VoidCallback onChangeNumber;

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  final _otp = TextEditingController();
  Timer? _timer;
  late int _wait;
  bool _incomplete = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _wait = widget.info.resendAfterSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _wait--);
      if (_wait <= 0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otp.dispose();
    super.dispose();
  }

  void _submit() {
    if (_otp.text.length == AppConstants.otpLength) {
      widget.onSubmit(_otp.text);
    } else {
      setState(() => _incomplete = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final muted = theme.textTheme.bodyMedium?.copyWith(
      color: colors.onSurfaceVariant,
    );
    final email = widget.info.emailMasked;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.enterOtpTitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 4),
        Text(
          l.otpSentTo('+91 ${widget.mobile}'),
          textAlign: TextAlign.center,
          style: muted,
        ),
        if (email != null)
          Text(
            l.otpAlsoEmail(email),
            textAlign: TextAlign.center,
            style: muted,
          ),
        const SizedBox(height: 20),
        _OtpBoxes(
          controller: _otp,
          enabled: !widget.isLoading,
          onChanged: () => setState(() => _incomplete = false),
          onSubmit: _submit,
        ),
        if (_incomplete)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l.invalidOtp,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
            ),
          ),
        const SizedBox(height: 24),
        AppButton(
          label: l.verifyOtp,
          isLoading: widget.isLoading,
          onPressed: _otp.text.length == AppConstants.otpLength
              ? _submit
              : null,
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: _wait > 0 || widget.isLoading
              ? null
              : () {
                  widget.onResend();
                  setState(_startTimer);
                },
          child: Text(_wait > 0 ? l.resendIn(_wait) : l.resendOtp),
        ),
        TextButton(
          onPressed: widget.isLoading ? null : widget.onChangeNumber,
          child: Text(l.changeNumber),
        ),
      ],
    );
  }
}

/// One invisible text field over a box per digit, so typing, pasting and the
/// keyboard behave as usual.
class _OtpBoxes extends StatelessWidget {
  const _OtpBoxes({
    required this.controller,
    required this.enabled,
    required this.onChanged,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final value = controller.text;
    return SizedBox(
      height: 66,
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < AppConstants.otpLength; i++)
                Container(
                  width: 58,
                  height: 66,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == value.length
                        ? colors.surface
                        : colors.primary.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      width: 1.5,
                      color: i == value.length
                          ? colors.primary
                          : Colors.transparent,
                    ),
                  ),
                  child: Text(
                    i < value.length ? value[i] : '',
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
            ],
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextFormField(
                controller: controller,
                enabled: enabled,
                autofocus: true,
                showCursor: false,
                expands: true,
                maxLines: null,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(AppConstants.otpLength),
                ],
                onChanged: (_) => onChanged(),
                onFieldSubmitted: (_) => onSubmit(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
