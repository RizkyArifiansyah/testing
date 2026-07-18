import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/user_model.dart';
import '../data/services/user_service.dart';
import 'app_state_controller.dart';

class UsersController extends GetxController {
  UsersController() : _userService = Get.find<UserService>();

  final UserService _userService;
  final appStateController = Get.find<AppStateController>();

  final users = <UserModel>[].obs;
  final isInitialLoading = false.obs;
  final isLoadingMore = false.obs;
  final hasMore = true.obs;
  final errorMessage = RxnString();

  final scrollController = ScrollController();

  int _currentPage = 0;
  static const int _perPage = 10;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    loadFirstPage();
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  Future<void> loadFirstPage() async {
    _currentPage = 0;
    hasMore.value = true;
    users.clear();
    errorMessage.value = null;
    isInitialLoading.value = true;
    try {
      await _loadPage(page: 1, reset: true);
    } finally {
      isInitialLoading.value = false;
    }
  }

  Future<void> refreshUsers() => loadFirstPage();

  Future<void> _loadPage({required int page, required bool reset}) async {
    try {
      final result = await _userService.fetchUsers(
        page: page,
        perPage: _perPage,
      );
      _currentPage = result.page;
      hasMore.value = result.page < result.totalPages;

      if (reset) {
        users.assignAll(result.users);
      } else {
        users.addAll(result.users);
      }
    } catch (error) {
      errorMessage.value = error.toString();
      rethrow;
    }
  }

  Future<void> loadMore() async {
    if (isInitialLoading.value || isLoadingMore.value || !hasMore.value) {
      return;
    }

    isLoadingMore.value = true;
    try {
      await _loadPage(page: _currentPage + 1, reset: false);
    } finally {
      isLoadingMore.value = false;
    }
  }

  void selectUser(UserModel user) {
    appStateController.setSelectedUserName(user.fullName);
    Get.back();
  }

  void _onScroll() {
    if (!scrollController.hasClients) {
      return;
    }

    final threshold = scrollController.position.maxScrollExtent - 200;
    if (scrollController.position.pixels >= threshold) {
      loadMore();
    }
  }
}
