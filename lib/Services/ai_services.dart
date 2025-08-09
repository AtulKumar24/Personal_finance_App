import 'package:firebase_ai/firebase_ai.dart';
import 'package:get/get.dart';

class AiService extends GetxService {
  late GenerativeModel _model;

  @override
  void onInit() {
    super.onInit();
    _model = FirebaseAI.googleAI().generativeModel(model: 'gemini-2.5-flash');
  }

  Future<String?> getFinancialAdvice() async {
    try {
      final prompt = [Content.text('Give me financial advice for better money management. Keep it short and practical.')];
      final result = await _model.generateContent(prompt);
      return result.text;
    } catch (e) {
      return 'Unable to get advice right now. Try again later.';
    }
  }
}