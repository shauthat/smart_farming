import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_farming/blocs/auth/auth_bloc.dart';
import 'package:smart_farming/ui/app/main_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final List<FocusNode> _focusNodes = List.generate(
    2,
    (_) => FocusNode(),
  );
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.indigoAccent[700],
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: size.height - MediaQuery.of(context).padding.top,
            ),
            child: Column(
              children: [
                const Expanded(
                  flex: 1,
                  child: Center(),
                ),
                Expanded(
                  flex: 9,
                  child: buildCard(
                    context,
                    _formKey,
                    _emailController,
                    _passwordController,
                    _focusNodes,
                    size,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCard(
      BuildContext context,
      GlobalKey<FormState> formKey,
      TextEditingController emailController,
      TextEditingController passwordController,
      List<FocusNode> focusNodes,
      Size size) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40), topRight: Radius.circular(40)),
        color: Colors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              logo(size.height / 8, size.height / 8),
              SizedBox(
                height: size.height * 0.03,
              ),
              richText(24),
              SizedBox(
                height: size.height * 0.05,
              ),
              emailTextFormField(
                controller: emailController,
                focusNode: focusNodes[0],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email wajib diisi.';
                  }
                  if (value.isNotEmpty) {
                    final RegExp emailRegex =
                        RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,6}$');
                    if (!emailRegex.hasMatch(value)) {
                      return 'Email tidak valid.';
                    }
                  }
                  return null;
                },
                size: size,
              ),
              SizedBox(
                height: size.height * 0.02,
              ),
              passwordTextFormField(
                controller: passwordController,
                focusNode: focusNodes[1],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password wajib diisi.';
                  }

                  return null;
                },
                size: size,
              ),
              SizedBox(
                height: size.height * 0.03,
              ),
              ElevatedButton(
                  onPressed: () {
                    if ((formKey.currentState?.validate() ?? false) &&
                        context.read<AuthBloc>().state.maybeWhen(
                              loading: () => false,
                              orElse: () => true,
                            )) {
                      context.read<AuthBloc>().add(
                            AuthEvent.login(
                              email: emailController.text,
                              password: passwordController.text,
                            ),
                          );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigoAccent[700],
                    minimumSize: Size(double.infinity, size.height / 14),
                    elevation: 2,
                  ),
                  child: BlocConsumer<AuthBloc, AuthState>(
                    listener: (context, state) {
                      state.whenOrNull(
                        authenticated: (user) => Navigator.pushReplacement(
                            context, MaterialPageRoute(
                          builder: (context) {
                            return const MainPage();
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
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () => const SizedBox(
                          width: 25,
                          height: 25,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                        orElse: () => Text(
                          'Masuk',
                          style: GoogleFonts.inter(
                            fontSize: 16.0,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                  )),
              SizedBox(
                height: size.height * 0.04,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget logo(double height_, double width_) {
    return Image.asset(
      'assets/images/smart-farming.png',
      height: height_,
      width: width_,
    );
  }

  Widget richText(double fontSize) {
    return Text.rich(
      TextSpan(
        style: GoogleFonts.inter(
          fontSize: fontSize,
          letterSpacing: 2.000000061035156,
          fontWeight: FontWeight.w800,
        ),
        children: [
          TextSpan(
            text: 'SMART',
            style: TextStyle(
              color: Colors.indigoAccent[700],
            ),
          ),
          const TextSpan(
            text: 'FARMING',
            style: TextStyle(
              color: Color(0xFFFE9879),
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget emailTextFormField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String? Function(String?) validator,
    required Size size,
  }) {
    return Container(
      alignment: Alignment.center,
      height: size.height / 11,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          width: 1.0,
          color: const Color(0xFFEFEFEF),
        ),
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        style: GoogleFonts.inter(
          fontSize: 16.0,
          color: const Color(0xFF15224F),
        ),
        maxLines: 1,
        cursorColor: const Color(0xFF15224F),
        onTapOutside: (_) {
          focusNode.unfocus();
        },
        decoration: InputDecoration(
            icon: const Icon(
              Icons.email,
              color: Color(0xFF969AA8),
            ),
            labelText: 'Email',
            labelStyle: GoogleFonts.inter(
              fontSize: 12.0,
              color: const Color(0xFF969AA8),
            ),
            border: InputBorder.none),
      ),
    );
  }

  Widget passwordTextFormField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String? Function(String?) validator,
    required Size size,
  }) {
    return Container(
      alignment: Alignment.center,
      height: size.height / 11,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          width: 1.0,
          color: const Color(0xFFEFEFEF),
        ),
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        style: GoogleFonts.inter(
          fontSize: 16.0,
          color: const Color(0xFF15224F),
        ),
        maxLines: 1,
        obscureText: true,
        keyboardType: TextInputType.visiblePassword,
        cursorColor: const Color(0xFF15224F),
        onTapOutside: (_) {
          focusNode.unfocus();
        },
        decoration: InputDecoration(
            icon: const Icon(
              Icons.lock,
              color: Color(0xFF969AA8),
            ),
            labelText: 'Password',
            labelStyle: GoogleFonts.inter(
              fontSize: 12.0,
              color: const Color(0xFF969AA8),
            ),
            border: InputBorder.none),
      ),
    );
  }

  Widget footerText() {
    return Text.rich(
      TextSpan(
        style: GoogleFonts.inter(
          fontSize: 12.0,
          color: const Color(0xFF3B4C68),
        ),
        children: const [
          TextSpan(
            text: 'Don’t have an account ?',
          ),
          TextSpan(
            text: ' ',
            style: TextStyle(
              color: Color(0xFFFF5844),
            ),
          ),
          TextSpan(
            text: 'Sign up',
            style: TextStyle(
              color: Color(0xFFFF5844),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
