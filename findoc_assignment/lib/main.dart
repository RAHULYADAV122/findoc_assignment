import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'src/bloc/login/login_bloc.dart';
import 'src/repository/auth_repository.dart';
import 'src/screens/login_screen.dart';
import 'src/bloc/home/home_bloc.dart';
import 'src/repository/image_repository.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LoginBloc(AuthRepository())),
        BlocProvider(create: (_) => HomeBloc(ImageRepository())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
