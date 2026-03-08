import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_api/core/data/cubit/user_cubit.dart';
import 'package:tech_api/core/data/repo/User_repository.dart';
import 'package:tech_api/core/data/web_services/api_services.dart';

import 'package:tech_api/screens/sign_in_screen.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) =>
          UserCubit(userRepository: UserRepository(ApiService())),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignInScreen(),
    );
  }
}
