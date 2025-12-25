import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts_kelompok1/providers/user_provider.dart';
import 'package:uts_kelompok1/models/user_model.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserProvider>().loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leadingWidth: 72,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE6F4E7), width: 1.4),
              ),
              child: const Icon(Icons.arrow_back, color: Color(0xFF2C3E50)),
            ),
          ),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Consumer<UserProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = provider.user;
          if (user == null) {
            return const Center(child: Text('User details not found.'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildProfileAvatar(user.profileImage),
                const SizedBox(height: 18),
                Text(
                  user.name,
                  style: const TextStyle(
                    color: Color(0xFF2C3E50),
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Customer',
                  style: TextStyle(
                    color: Color(0xFF8C9AAE),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Enjoy fresh groceries delivered right to your doorstep with Kede.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF7F8C8D),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                _buildDetailsSection(user),
                const SizedBox(height: 32),
                _buildLogoutButton(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileAvatar(String? imageUrl) {
    return SizedBox(
      width: 140,
      height: 140,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: imageUrl != null && imageUrl.isNotEmpty
            ? Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildDefaultAvatar(),
              )
            : _buildDefaultAvatar(),
      ),
    );
  }

  Widget _buildDefaultAvatar() {
    return Container(
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.person,
        size: 72,
        color: Color(0xFFB0BEC5),
      ),
    );
  }

  Widget _buildDetailsSection(UserModel user) {
    final details = [
      MapEntry('Full Name', user.name),
      MapEntry('Email Address', user.email),
      MapEntry('Phone', user.phone ?? ''),
    ];

    return Column(
      children: [
        for (var i = 0; i < details.length; i++)
          _buildInfoRow(
            details[i],
            showDivider: i != details.length - 1,
          ),
      ],
    );
  }

  Widget _buildInfoRow(
    MapEntry<String, String> field, {
    bool showDivider = true,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: showDivider ? 16 : 0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  field.key,
                  style: const TextStyle(
                    color: Color(0xFF8C9AAE),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  field.value,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: Color(0xFF2C3E50),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (showDivider) const SizedBox(height: 12),
          if (showDivider)
            const Divider(
              color: Color(0xFFE5E7EB),
              thickness: 1,
              height: 0,
            ),
          if (showDivider) const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          // Implement logout logic here if desired
          Navigator.of(context).pushReplacementNamed('/signin');
        },
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: const BorderSide(color: Colors.redAccent),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: const Text(
          'Logout',
          style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

