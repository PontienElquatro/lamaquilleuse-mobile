import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/theme/app_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController();
  final _formKey   = GlobalKey<FormState>();

  @override
  void dispose() { _emailCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (ctx, state) {
        if (state is AuthForgotPasswordSent) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            const SnackBar(content: Text('Lien envoyé ! Vérifiez votre email.'), backgroundColor: AppColors.success),
          );
          Navigator.pop(ctx);
        }
        if (state is AuthError) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      builder: (ctx, state) => Scaffold(
        appBar: AppBar(title: const Text("Mot de passe oublié")),
        body: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppSpacing.lg),
                const Icon(Icons.lock_reset, size: 64, color: AppColors.primary),
                const SizedBox(height: AppSpacing.lg),
                Text("Entrez votre email et nous vous enverrons un lien pour réinitialiser votre mot de passe.",
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
                const SizedBox(height: AppSpacing.xl),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(hintText: 'Votre email', prefixIcon: Icon(Icons.email_outlined, color: AppColors.textHint)),
                  validator: (v) => (v == null || !v.contains('@')) ? 'Email invalide' : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                ElevatedButton(
                  onPressed: state is AuthLoading ? null : () {
                    if (_formKey.currentState!.validate()) {
                      ctx.read<AuthBloc>().add(AuthForgotPasswordRequested(_emailCtrl.text.trim()));
                    }
                  },
                  child: state is AuthLoading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: AppColors.white, strokeWidth: 2))
                    : const Text("Envoyer le lien"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
