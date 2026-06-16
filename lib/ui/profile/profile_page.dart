import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smart_farming/blocs/auth/auth_bloc.dart';
import 'package:smart_farming/blocs/profile/profile_bloc.dart';
import 'package:smart_farming/ui/auth/login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ProfileBloc>().add(const ProfileEvent.viewProfile());
        await Future.delayed(const Duration(seconds: 1));
      },
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                BlocConsumer<ProfileBloc, ProfileState>(
                  listener: (context, state) {
                    state.whenOrNull(
                      error: (error) => showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) => Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(error.type ==
                                          'DioExceptionType.connectionError'
                                      ? 'Gagal terhubung ke server. Silakan periksa koneksi internet Anda.'
                                      : error.message ?? 'Error'),
                                ),
                                const SizedBox(height: 15),
                                TextButton(
                                  onPressed: () {
                                    context
                                        .read<ProfileBloc>()
                                        .add(const ProfileEvent.viewProfile());
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Refresh'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  builder: (context, state) => state.maybeWhen(
                    loaded: (user) => ListTile(
                      leading: const Icon(
                        Icons.account_circle,
                        size: 36,
                      ),
                      title: Text(
                        user.name ?? '-',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        user.email,
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      isThreeLine: true,
                    ),
                    orElse: () => const ProfileShimmer(),
                  ),
                ),
                const Divider(
                  color: Colors.black45,
                  height: 5,
                ),
              ],
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 20, top: 20, right: 20, bottom: 24),
            child: ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return Container(
                      padding: const EdgeInsets.all(18),
                      height: 200,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Yakin mau keluar? Anda perlu login kembali.',
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              context
                                  .read<AuthBloc>()
                                  .add(const AuthEvent.logout());
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red[100],
                                minimumSize: const Size(double.infinity, 40),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20))),
                            child: BlocConsumer<AuthBloc, AuthState>(
                              listener: (context, state) {
                                state.whenOrNull(
                                  loggedOut: () => Navigator.pushReplacement(
                                      context, MaterialPageRoute(
                                    builder: (context) {
                                      return const LoginPage();
                                    },
                                  )),
                                  error: (error) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        backgroundColor: Colors.red,
                                        content: Text(error.message!),
                                      ),
                                    );
                                  },
                                );
                              },
                              builder: (context, state) => state.maybeWhen(
                                loading: () => Center(
                                  child: SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: CircularProgressIndicator(
                                        color: Colors.red[900]),
                                  ),
                                ),
                                orElse: () => Text(
                                  'Keluar',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.red[900],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.red[600],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: Text(
                'Keluar',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red[50]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 10.0,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                  Container(
                    width: double.infinity,
                    height: 10.0,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 8.0),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
