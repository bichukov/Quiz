import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fp_1/generated/l10n.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  AppProvider get appProvider => AppProvider.of(context);
  final _formKey = GlobalKey<FormState>();
  final _emailTextController = TextEditingController();
  final _passwordTextController = TextEditingController();

  Future<void> _registerInWithEmailAndPassword() async {
    try {
      final validateState = _formKey.currentState?.validate() ?? false;
      if (validateState) {
        final email = _emailTextController.value.text;
        final password = _passwordTextController.value.text;
        final authService = appProvider.authService;
        await authService.registerWithEmailAndPassword(email, password);
      }
    } on FirebaseAuthException  catch (e) {
      appProvider.snackBarDispatcher(e.message ?? '');
    }
    catch (e) {
      appProvider.snackBarDispatcher(e.toString());
    }
  }
  @override
  void dispose() {
    _emailTextController.dispose();
    _passwordTextController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Регистрация'),),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Center(

                    child:
                      Text(
                        S.of(context).registr_2,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      ),


                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: TextFormField(
                    controller: _emailTextController,
                    decoration: InputDecoration(
                      label: Text(S.of(context).email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordTextController,
                  decoration: InputDecoration(
                    label: Text(S.of(context).password),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    return null;
                  },
                  obscureText: true,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      return SizedBox(
                        width: width,
                        child: ElevatedButton(
                          onPressed: _registerInWithEmailAndPassword,
                          child: Text(S.of(context).registr),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
