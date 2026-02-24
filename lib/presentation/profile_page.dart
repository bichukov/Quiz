import 'package:flutter/material.dart';
import 'package:fp_1/generated/l10n.dart';
import 'package:fp_1/presentation/providers/app_provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).profile), centerTitle: true),
      body: SafeArea(
        child: StreamBuilder(
          stream: AppProvider.of(context).authService.userStream,
          builder: (context, snapshot) {
            final user = snapshot.data;
            if (user == null) return SizedBox.shrink();
            final uuid = user.uid;
            final email = user.email ?? '';
            final name = user.displayName ?? '';
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment:  CrossAxisAlignment.center,
                children: [
                  Text(uuid),
                  Text(email),
                  Text(name),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
