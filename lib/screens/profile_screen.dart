import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tech_api/data/cubit/user_cubit.dart';
import 'package:tech_api/data/cubit/user_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<UserCubit>().getUser();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          final cubit = context.read<UserCubit>();

          if (state is getUserLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is getUserFaliur) {
            return Center(
              child: Text(
                "Error: ${state.message}",
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            );
          } else if (state is getUserSuccess && cubit.userProfile != null) {
            final user = cubit.userProfile!;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
              child: Column(
                children: [
                  // Profile Picture with shadow
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: const AssetImage(
                        "assets/images/avatar.png",
                      ),
                      backgroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Name Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.person, color: Colors.blue),
                      title: Text(
                        "${user.firstName} ${user.lastName}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Email Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.email, color: Colors.red),
                      title: Text(user.email ?? "-"),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Phone Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.phone, color: Colors.green),
                      title: Text(user.phone ?? "-"),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Username Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.account_circle,
                        color: Colors.orange,
                      ),
                      title: Text(user.username ?? "-"),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Address Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.location_on,
                        color: Colors.purple,
                      ),
                      title: Text(
                        "${user.address?.street ?? "-"}, ${user.address?.city ?? "-"}, ${user.address?.state ?? "-"}, ${user.address?.country ?? "-"}",
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Company Card
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.business, color: Colors.teal),
                      title: Text(user.company?.name ?? "-"),
                      subtitle: Text(user.company?.jobTitle ?? "-"),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          } else {
            return const Center(child: Text("No data available"));
          }
        },
      ),
    );
  }
}
