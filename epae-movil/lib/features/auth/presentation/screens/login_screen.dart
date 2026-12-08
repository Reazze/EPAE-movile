import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_config.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/widgets/brand_logo.dart';
import '../../../../core/widgets/network_background.dart';
import '../../data/datasources/remembered_dni_storage.dart';
import '../providers/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dniController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;
  bool _remember = false;

  @override
  void initState() {
    super.initState();
    unawaited(_loadRememberedDni());
  }

  @override
  void dispose() {
    _dniController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loadRememberedDni() async {
    final dni = await ref.read(rememberedDniStorageProvider).read();
    if (!mounted || dni == null) return;
    setState(() {
      _dniController.text = dni;
      _remember = true;
    });
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final dni = _dniController.text.trim();
    final storage = ref.read(rememberedDniStorageProvider);
    if (_remember) {
      await storage.save(dni);
    } else {
      await storage.clear();
    }
    if (!mounted) return;

    await ref.read(authControllerProvider.notifier).login(
          dni: dni,
          password: _passwordController.text,
        );
  }

  void _forgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Para restablecer tu contraseña, contacta a la administración del CETPRO EPAE.',
        ),
      ),
    );
  }

  String _messageOf(Failure failure) {
    if (failure is ValidationFailure && failure.fieldErrors.isNotEmpty) {
      return failure.fieldErrors.values.first.first;
    }
    return failure.message;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authControllerProvider);
    final isLoading = state.isLoading;
    final error = state.hasError ? state.error : null;
    final message = error is Failure ? _messageOf(error) : null;

    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: scheme.surfaceContainerHighest,
      body: NetworkBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Center(child: BrandLogo(width: 230)),
                        const SizedBox(height: 36),
                        Text(
                          'Iniciar sesión',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: scheme.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Ingresa a tu cuenta para continuar',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 28),
                        if (AppConfig.useMockAuth) ...[
                          const Text(
                            'Prueba: estudiante 70302213 / Estudiante1234 o '
                            '12345678 / Demo1234; docente 87654321 / Demo1234.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (message != null) ...[
                          _ErrorBanner(message: message),
                          const SizedBox(height: 16),
                        ],
                        TextFormField(
                          controller: _dniController,
                          enabled: !isLoading,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.username],
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(8),
                          ],
                          decoration: InputDecoration(
                            hintText: 'DNI',
                            fillColor: scheme.surface,
                            prefixIcon: const Icon(Icons.badge_outlined),
                          ),
                          validator: (value) =>
                              RegExp(r'^\d{8}$').hasMatch(value?.trim() ?? '')
                                  ? null
                                  : 'Ingresa un DNI de 8 dígitos.',
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passwordController,
                          enabled: !isLoading,
                          obscureText: _obscure,
                          enableSuggestions: false,
                          autocorrect: false,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.password],
                          onFieldSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            hintText: 'Contraseña',
                            fillColor: scheme.surface,
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () =>
                                  setState(() => _obscure = !_obscure),
                              icon: Icon(
                                _obscure
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
                          validator: (value) => (value == null || value.isEmpty)
                              ? 'Ingresa tu contraseña.'
                              : null,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Checkbox(
                              value: _remember,
                              onChanged: isLoading
                                  ? null
                                  : (v) =>
                                      setState(() => _remember = v ?? false),
                            ),
                            const Text('Recordarme'),
                            Flexible(
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: isLoading ? null : _forgotPassword,
                                  child: const Text(
                                    '¿Olvidaste tu contraseña?',
                                    maxLines: 1,
                                    softWrap: false,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: isLoading ? null : _submit,
                          child: isLoading
                              ? SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: scheme.onPrimary,
                                  ),
                                )
                              : const Text('Iniciar sesión'),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          '¿Problemas para ingresar? Contacta a la administración del CETPRO EPAE.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: error.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: error),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: TextStyle(color: error))),
        ],
      ),
    );
  }
}
