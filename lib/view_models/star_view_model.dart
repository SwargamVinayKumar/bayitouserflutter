import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../api/api_provider.dart';
import '../api/end_points.dart';
import '../models/responseModels/star_response_model.dart';
import '../utils/custom_color.dart';

/// Bayito Star tab: stories → levels → gift vouchers
class StarViewModel extends GetxController {
  final apiProvider = Get.put(ApiProvider());

  final data = Rxn<BayitoStarData>();
  final loading = false.obs;
  final error = ''.obs;
  final busyKey = ''.obs; // tier key / voucher id currently being claimed

  // stories list
  final stories = <StarStory>[].obs;
  final storiesLoading = false.obs;
  final storiesDone = false.obs;
  int _storiesPage = 1;

  /// badge on the bottom tab: levels ready to claim + delivered codes not opened yet
  int get badgeCount => (data.value?.readyToClaim ?? 0) + (data.value?.unseenVouchers ?? 0) + (data.value?.offers.length ?? 0);

  Future<Map<String, dynamic>> _post(String path, Map<String, dynamic> body) async {
    final response = await apiProvider.post(path, body);
    final b = response.body;
    if (!response.isOk || b == null || b is! Map) {
      throw 'Something went wrong (${response.statusCode ?? 0})';
    }
    final map = b.cast<String, dynamic>();
    if (map['status'] != 1) throw '${map['message'] ?? 'Request failed'}';
    return map;
  }

  void _toast(String title, String msg, {bool error = false}) {
    Get.snackbar(title, msg,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: error ? CustomColors.red : CustomColors.secondary,
        colorText: Colors.white,
        margin: const EdgeInsets.all(12));
  }

  Future<void> fetch({bool silent = false}) async {
    if (!silent) loading.value = true;
    error.value = '';
    try {
      final res = await _post(EndPoints.fetchBayitoStar, {});
      final d = res['data'];
      if (d is Map) data.value = BayitoStarData.fromJson(d.cast<String, dynamic>());
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  Future<bool> claimTier(String tierKey, List<String> brandKeys) async {
    busyKey.value = tierKey;
    try {
      final res = await _post(EndPoints.claimStarTier, {'tierKey': tierKey, 'brandKeys': brandKeys});
      await fetch(silent: true);
      _toast('Claimed!', '${res['message'] ?? 'Your voucher is on its way'}');
      return true;
    } catch (e) {
      _toast('Could not claim', e.toString(), error: true);
      return false;
    } finally {
      busyKey.value = '';
    }
  }

  Future<bool> claimOffer(String voucherId, String brandKey) async {
    busyKey.value = voucherId;
    try {
      final res = await _post(EndPoints.claimTargetedVoucher, {'voucherId': voucherId, 'brandKey': brandKey});
      await fetch(silent: true);
      _toast('Claimed!', '${res['message'] ?? 'Your voucher is on its way'}');
      return true;
    } catch (e) {
      _toast('Could not claim', e.toString(), error: true);
      return false;
    } finally {
      busyKey.value = '';
    }
  }

  Future<void> markSeen(String voucherId) async {
    try {
      await _post(EndPoints.markVoucherSeen, {'voucherId': voucherId});
      fetch(silent: true);
    } catch (_) {}
  }

  Future<void> fetchStories({bool refresh = false}) async {
    if (refresh) {
      _storiesPage = 1;
      storiesDone.value = false;
      stories.clear();
    }
    if (storiesLoading.value || storiesDone.value) return;
    storiesLoading.value = true;
    try {
      final res = await _post(EndPoints.fetchStarStories, {'page': _storiesPage});
      final list = (res['data'] is List ? res['data'] as List : const [])
          .whereType<Map>()
          .map((e) => StarStory.fromJson(e.cast<String, dynamic>()))
          .toList();
      stories.addAll(list);
      _storiesPage++;
      if (list.length < 20) storiesDone.value = true;
    } catch (e) {
      _toast('Error', e.toString(), error: true);
    } finally {
      storiesLoading.value = false;
    }
  }
}
