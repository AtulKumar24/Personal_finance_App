import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ai/firebase_ai.dart';

class AI{
String? response;
final model = FirebaseAI.googleAI().generativeModel(model: 'gemini-2.5-flash');

  final prompt = [Content.text('Tell me how to spend my money more effectively.')];

Future<String?> airesponse() async {
  try {
    final result = await model.generateContent(prompt);
    response = result.text;
    return response;
  } catch (e) {
    print('Error generating AI response: $e');
    return null;
  }
}
}