import 'package:flutter/material.dart';
import '../services/gemini_service.dart';

class ChatViewModel extends ChangeNotifier {
  final GeminiService _geminiService;
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;
  final ScrollController scrollController = ScrollController();

  ChatViewModel(this._geminiService);

  List<Map<String, String>> get messages => _messages;
  bool get isLoading => _isLoading;

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    _messages.add({'role': 'user', 'message': text.trim()});
    _isLoading = true;
    notifyListeners();
    _scrollToBottom();

    try {
      final response = await _geminiService.getResponse(text.trim());
      _messages.add({'role': 'bot', 'message': response});
    } catch (e) {
      _messages.add({'role': 'bot', 'message': 'Terjadi kesalahan. Silakan coba lagi.'});
    } finally {
      _isLoading = false;
      notifyListeners();
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}