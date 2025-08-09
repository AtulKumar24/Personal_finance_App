import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../View-Model/ai_viewmodel.dart';

class AiView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final aiViewModel = Get.put(AiViewModel());

    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Financial Guide', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff202A38),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: aiViewModel.getAdvice,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                children: [
                  Icon(Icons.psychology, color: Colors.deepPurple, size: 30),
                  SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      'AI Financial Advisor',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xff202A38),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Obx(() {
                  if (aiViewModel.isLoading.value) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(color: Colors.deepPurple),
                          SizedBox(height: 20),
                          Text('Getting advice...', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    );
                  }
                  return SingleChildScrollView(
                    child: Text(
                      aiViewModel.aiResponse.value,
                      style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: aiViewModel.getAdvice,
                icon: const Icon(Icons.refresh),
                label: const Text('Get New Advice'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}