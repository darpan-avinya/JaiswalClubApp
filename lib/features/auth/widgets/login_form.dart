import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';

/// Step 1 of login: the mobile number.
class MobileForm extends StatefulWidget {
  const MobileForm({
    super.key,
    required this.isLoading,
    required this.onSubmit,
  });

  final bool isLoading;
  final ValueChanged<String> onSubmit;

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
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _mobile,
            label: l.mobileNumber,
            prefixText: '+91 ',
            prefixIcon: Icons.phone_android,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            enabled: !widget.isLoading,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(AppConstants.mobileLength),
            ],
            onFieldSubmitted: (_) => _submit(),
            // Indian mobile numbers are 10 digits and start with 6 to 9.
            validator: (value) => RegExp(r'^[6-9]\d{9}$').hasMatch(value ?? '')
                ? null
                : l.invalidMobile,
          ),
          const SizedBox(height: 24),
          AppButton(
            label: l.sendOtp,
            isLoading: widget.isLoading,
            onPressed: _submit,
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
    required this.isLoading,
    required this.onSubmit,
    required this.onResend,
    required this.onChangeNumber,
  });

  final String mobile;
  final bool isLoading;
  final ValueChanged<String> onSubmit;
  final VoidCallback onResend;
  final VoidCallback onChangeNumber;

  @override
  State<OtpForm> createState() => _OtpFormState();
}

class _OtpFormState extends State<OtpForm> {
  final _formKey = GlobalKey<FormState>();
  final _otp = TextEditingController();
  Timer? _timer;
  int _wait = AppConstants.otpResendSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _wait = AppConstants.otpResendSeconds;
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
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit(_otp.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.otpSentTo('+91 ${widget.mobile}'),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          AppTextField(
            controller: _otp,
            label: l.enterOtp,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            enabled: !widget.isLoading,
            autofocus: true,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(AppConstants.otpLength),
            ],
            onFieldSubmitted: (_) => _submit(),
            validator: (value) =>
                value?.length == AppConstants.otpLength ? null : l.invalidOtp,
          ),
          const SizedBox(height: 24),
          AppButton(
            label: l.verifyOtp,
            isLoading: widget.isLoading,
            onPressed: _submit,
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
      ),
    );
  }
}
