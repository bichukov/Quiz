import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fp_1/app/navigation/routes/login_route.dart';
import 'package:fp_1/generated/l10n.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatefulWidget {
  final LoginRoute route;

  const LoginPage({required this.route, super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginRoute get route => widget.route;

  AppProvider get appProvider => AppProvider.of(context);
  final _formKey = GlobalKey<FormState>();
  final _emailTextController = TextEditingController();
  final _passwordTextController = TextEditingController();

  Future<void> _signInWithEmailAndPassword() async {
    try {
      final validateState = _formKey.currentState?.validate() ?? false;
      if (validateState) {
        final email = _emailTextController.value.text;
        final password = _passwordTextController.value.text;
        final authService = appProvider.authService;
        await authService.signInWithEmailAndPassword(email, password);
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
    debugPrint(AppProvider.of(context).authService.currentUser?.displayName);

    return Scaffold(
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
                  child: Column(
                    children: [
                      Text(
                        S.of(context).sign_in,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          S.of(context).sign_in_message,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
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
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: width,
                            child: ElevatedButton(
                              onPressed: _signInWithEmailAndPassword,
                              child: Text(S.of(context).sign_in),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: SizedBox(
                              width: width,
                              child: OutlinedButton(
                                onPressed: () {
                                  context.pushNamed(
                                    route.registerRoute.routeName,
                                  );
                                },
                                child: Text(S.of(context).registr),
                              ),
                            ),
                          ),
                        ],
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
