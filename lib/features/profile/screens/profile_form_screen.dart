import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/failure_message.dart';
import '../../../core/router/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_date_field.dart';
import '../../../shared/widgets/app_dialog.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_field_frame.dart';
import '../../../shared/widgets/app_field_row.dart';
import '../../../shared/widgets/app_loading_indicator.dart';
import '../../../shared/widgets/app_select_field.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../auth/bloc/auth_bloc.dart';
import '../../auth/bloc/auth_event.dart';
import '../../auth/bloc/auth_state.dart';
import '../../auth/models/user_model.dart';
import '../bloc/profile_form_cubit.dart';
import '../models/profile_form_data.dart';
import '../widgets/photo_source_sheet.dart';
import '../widgets/profile_labels.dart';
import '../widgets/profile_photo.dart';

/// Registration of [newMobile], or editing the signed-in user's profile when
/// it is `null`.
class ProfileFormScreen extends StatefulWidget {
  const ProfileFormScreen({super.key, this.newMobile});

  final String? newMobile;

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _address = TextEditingController();

  DateTime? _dateOfBirth;
  String? _gender;
  int? _stateId;
  int? _cityId;
  int? _educationId;
  int? _professionId;
  bool _hidePhone = false;
  String? _photo;
  late final UserModel? _user;

  bool get _registering => widget.newMobile != null;

  @override
  void initState() {
    super.initState();
    final auth = context.read<AuthBloc>().state;
    _user = !_registering && auth is AuthAuthenticated ? auth.user : null;
    final profile = _user?.profile;
    // Without a profile yet, the account's name is the starting point.
    final name = _user?.name.trim().split(RegExp(r'\s+')) ?? const [''];
    _firstName.text = profile?.firstName ?? name.first;
    _lastName.text = profile?.lastName ?? name.skip(1).join(' ');
    _email.text = _user?.email ?? '';
    _address.text = profile?.address ?? '';
    _dateOfBirth = profile?.dateOfBirth;
    _gender = profile?.gender;
    _stateId = profile?.stateId;
    _cityId = profile?.cityId;
    _educationId = profile?.educationId;
    _professionId = profile?.professionId;
    _hidePhone = profile?.hidePhoneNumber ?? false;
    context.read<ProfileFormCubit>().load(stateId: _stateId);
  }

  @override
  void dispose() {
    for (final c in [_firstName, _lastName, _email, _address]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final source = await showPhotoSourceSheet(context);
    if (source == null) return;
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        // Keeps uploads small; the API allows up to 10 MB.
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
        requestFullMetadata: false,
      );
      if (file != null && mounted) setState(() => _photo = file.path);
    } on PlatformException catch (e) {
      if (!mounted) return;
      final l = AppLocalizations.of(context);
      // Refused permission: the form still works, the photo is optional.
      final denied = switch (e.code) {
        'camera_access_denied' || 'camera_access_restricted' => l.cameraDenied,
        'photo_access_denied' || 'photo_access_restricted' => l.photosDenied,
        _ => null,
      };
      if (denied == null) {
        AppSnackBar.show(context, l.photoNotPicked, type: AppSnackType.error);
      } else {
        await showAppDialog(
          context,
          title: l.permissionNeeded,
          message: denied,
        );
      }
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      AppSnackBar.show(
        context,
        AppLocalizations.of(context).fillRequired,
        type: AppSnackType.warning,
      );
      return;
    }
    String? optional(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();
    context.read<ProfileFormCubit>().submit(
      ProfileFormData(
        firstName: _firstName.text.trim(),
        lastName: _lastName.text.trim(),
        email: optional(_email),
        dateOfBirth: _dateOfBirth!,
        gender: _gender!,
        stateId: _stateId!,
        cityId: _cityId!,
        address: optional(_address),
        educationId: _educationId,
        professionId: _professionId,
        hidePhoneNumber: _hidePhone,
      ),
      newMobile: widget.newMobile,
      photoPath: _photo,
    );
  }

  void _onState(BuildContext context, ProfileFormState state) {
    final l = AppLocalizations.of(context);
    final failure = state.failure;
    if (failure != null && state.status != ProfileFormStatus.loadFailed) {
      AppSnackBar.show(
        context,
        failureMessage(l, failure),
        type: AppSnackType.error,
      );
      // The 15 minutes after the OTP check are over: start again.
      if (failure.code == 'PHONE_NOT_VERIFIED') context.pop();
    }
    if (state.status != ProfileFormStatus.saved) return;
    AppSnackBar.show(
      context,
      state.photoFailed
          ? l.photoFailed
          : (_registering ? l.registrationDone : l.profileSaved),
      type: state.photoFailed ? AppSnackType.warning : AppSnackType.success,
      duration: const Duration(seconds: 4),
    );
    context.read<AuthBloc>().add(AuthUserUpdated(state.user!));
    if (!_registering) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (_registering && state is AuthAuthenticated) {
          context.go(RouteNames.splash);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_registering ? l.screenRegister : l.screenProfileEdit),
        ),
        body: BlocConsumer<ProfileFormCubit, ProfileFormState>(
          listener: _onState,
          builder: (context, state) {
            if (state.status == ProfileFormStatus.loading) {
              return const AppLoadingIndicator();
            }
            final lookups = state.lookups;
            if (lookups == null) {
              return AppErrorView(
                message: state.failure == null
                    ? l.errorServer
                    : failureMessage(l, state.failure!),
                onRetry: () =>
                    context.read<ProfileFormCubit>().load(stateId: _stateId),
              );
            }
            return _form(context, state);
          },
        ),
      ),
    );
  }

  Widget _form(BuildContext context, ProfileFormState state) {
    final l = AppLocalizations.of(context);
    final lookups = state.lookups!;
    final saving =
        state.status == ProfileFormStatus.saving ||
        state.status == ProfileFormStatus.saved;
    String? required(String? v) =>
        (v ?? '').trim().isEmpty ? l.requiredField : null;
    const gap = SizedBox(height: 14);
    final hasPhoto = _photo != null || _user?.profile?.image != null;

    // Not a lazy list: every field must exist to be validated. SafeArea keeps
    // the button clear of the gesture bar or navigation buttons.
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: IconButton(
                      tooltip: hasPhoto ? l.changePhoto : l.addPhoto,
                      onPressed: saving ? null : _pickPhoto,
                      icon: ProfilePhoto(
                        path: _user?.profile?.image,
                        picked: _photo,
                        emptyIcon: Icons.photo_camera_outlined,
                      ),
                    ),
                  ),
                  gap,
                  AppFieldRow(
                    AppTextField(
                      controller: _firstName,
                      label: l.firstName,
                      isRequired: true,
                      enabled: !saving,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [LengthLimitingTextInputFormatter(75)],
                      validator: required,
                    ),
                    AppTextField(
                      controller: _lastName,
                      label: l.surname,
                      isRequired: true,
                      enabled: !saving,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [LengthLimitingTextInputFormatter(74)],
                      validator: required,
                    ),
                  ),
                  gap,
                  AppFieldFrame(
                    label: l.mobileNumber,
                    isRequired: true,
                    child: InputDecorator(
                      decoration: const InputDecoration(enabled: false),
                      child: Text(
                        '+91 ${widget.newMobile ?? _user?.mobile ?? ''}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                  gap,
                  AppTextField(
                    controller: _email,
                    label: l.email,
                    enabled: !saving,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (v) {
                      final value = (v ?? '').trim();
                      return value.isEmpty ||
                              RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                  .hasMatch(value)
                          ? null
                          : l.invalidEmail;
                    },
                  ),
                  gap,
                  AppFieldRow(
                    AppDateField(
                      label: l.dateOfBirth,
                      value: _dateOfBirth,
                      isRequired: true,
                      enabled: !saving,
                      onChanged: (v) => setState(() => _dateOfBirth = v),
                    ),
                    AppSelectField<String>(
                      label: l.gender,
                      options: [
                        for (final g in genders) (g, genderLabel(l, g)),
                      ],
                      value: _gender,
                      isRequired: true,
                      enabled: !saving,
                      onChanged: (v) => setState(() => _gender = v),
                    ),
                  ),
                  gap,
                  AppFieldRow(
                    AppSelectField<int>(
                      label: l.stateLabel,
                      options: [for (final s in lookups.states) (s.id, s.name)],
                      value: _stateId,
                      isRequired: true,
                      enabled: !saving,
                      onChanged: (v) {
                        if (v == _stateId) return;
                        setState(() {
                          _stateId = v;
                          _cityId = null;
                        });
                        context.read<ProfileFormCubit>().loadCities(v);
                      },
                    ),
                    AppSelectField<int>(
                      label: l.cityLabel,
                      options: [for (final c in state.cities) (c.id, c.name)],
                      value: _cityId,
                      isRequired: true,
                      enabled: !saving && _stateId != null,
                      loading: state.citiesLoading,
                      hint: _stateId == null
                          ? l.selectStateFirst
                          : (!state.citiesLoading && state.cities.isEmpty
                                ? l.noOptions
                                : null),
                      onChanged: (v) => setState(() => _cityId = v),
                    ),
                  ),
                  gap,
                  AppTextField(
                    controller: _address,
                    label: l.address,
                    enabled: !saving,
                    maxLines: 3,
                    inputFormatters: [LengthLimitingTextInputFormatter(500)],
                  ),
                  gap,
                  AppFieldRow(
                    AppSelectField<int>(
                      label: l.education,
                      options: [
                        for (final e in lookups.educations) (e.id, e.name),
                      ],
                      value: _educationId,
                      enabled: !saving,
                      onChanged: (v) => setState(() => _educationId = v),
                    ),
                    AppSelectField<int>(
                      label: l.profession,
                      options: [
                        for (final p in lookups.professions) (p.id, p.name),
                      ],
                      value: _professionId,
                      enabled: !saving,
                      onChanged: (v) => setState(() => _professionId = v),
                    ),
                  ),
                  gap,
                  AppFieldFrame(
                    label: l.groupLabel,
                    child: InputDecorator(
                      decoration: const InputDecoration(enabled: false),
                      child: Text(
                        groupLabel(l, _user?.profile?.group) ?? l.groupAuto,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                  gap,
                  Card(
                    margin: EdgeInsets.zero,
                    child: SwitchListTile(
                      title: Text(l.hidePhone),
                      value: _hidePhone,
                      onChanged: saving
                          ? null
                          : (v) => setState(() => _hidePhone = v),
                    ),
                  ),
                  gap,
                  const SizedBox(height: 6),
                  AppButton(
                    label: _registering ? l.register : l.save,
                    isLoading: saving,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
