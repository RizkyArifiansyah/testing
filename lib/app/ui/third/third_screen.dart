import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/users_controller.dart';
import '../../data/models/user_model.dart';

class ThirdScreen extends GetView<UsersController> {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Third Screen'),
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Color(0xFF2D6A88),
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isInitialLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return RefreshIndicator(
          onRefresh: controller.refreshUsers,
          child: _buildBody(),
        );
      }),
    );
  }

  Widget _buildBody() {
    if (controller.errorMessage.value != null && controller.users.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          SizedBox(
            height: MediaQuery.of(Get.context!).size.height - 180,
            child: _StatusState(
              title: 'Unable to load users',
              message: controller.errorMessage.value ?? 'Unknown error',
              actionLabel: 'Retry',
              onPressed: controller.loadFirstPage,
            ),
          ),
        ],
      );
    }

    if (controller.users.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(24),
        children: [
          SizedBox(
            height: 360,
            child: _StatusState(
              title: 'No users found',
              message: 'Try pulling down to refresh the data.',
              actionLabel: 'Refresh',
              onPressed: controller.refreshUsers,
            ),
          ),
        ],
      );
    }

    return ListView.separated(
      controller: controller.scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount:
          controller.users.length + (controller.isLoadingMore.value ? 1 : 0),
      separatorBuilder: (_, __) =>
          const Divider(height: 1, indent: 88, endIndent: 24),
      itemBuilder: (context, index) {
        if (index >= controller.users.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 18),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        }

        final user = controller.users[index];
        return _UserTile(user: user, onTap: () => controller.selectUser(user));
      },
    );
  }
}

class _UserTile extends StatelessWidget {
  const _UserTile({required this.user, required this.onTap});

  final UserModel user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      onTap: onTap,
      leading: CircleAvatar(
        radius: 28,
        backgroundImage: NetworkImage(user.avatar),
        backgroundColor: Colors.grey.shade200,
      ),
      title: Text(
        user.fullName,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          user.email.toUpperCase(),
          style: const TextStyle(fontSize: 12, letterSpacing: 0.2),
        ),
      ),
    );
  }
}

class _StatusState extends StatelessWidget {
  const _StatusState({
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inbox_outlined,
              size: 56,
              color: Color(0xFF2D6A88),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 46,
              child: ElevatedButton(
                onPressed: onPressed,
                child: Text(actionLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
