import 'package:get/get.dart';
import '../Services/ai_services.dart';

class AiViewModel extends GetxController {
  final AiService _aiService = Get.put(AiService());

  final isLoading = false.obs;
  final aiResponse = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getAdvice();
  }

  Future<void> getAdvice() async {
    isLoading.value = true;
    String? response = await _aiService.getFinancialAdvice();
    aiResponse.value = response ?? 'No advice available';
    isLoading.value = false;
  }
}