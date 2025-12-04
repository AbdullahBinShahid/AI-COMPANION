import 'package:companion/config/configure.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/message.dart';

class GeminiService {
  late final GenerativeModel _model;
  late final ChatSession _chat;
  
  GeminiService() {
    // Check if API key is configured
    if (!ApiConfig.isConfigured()) {
      throw Exception(
        'API Key not configured! Please add your Gemini API key in config/api_config.dart'
      );
    }
    
    try {
      // Initialize with proper configuration
      // Using Gemini 2.5 Flash (Gemini 1.5 models are retired)
      _model = GenerativeModel(
        model: 'gemini-2.5-flash',  // Latest stable model
        apiKey: ApiConfig.geminiApiKey,
      );
      _chat = _model.startChat();
      print('Gemini 2.5 Flash initialized successfully');
    } catch (e) {
      print('Error initializing Gemini model: $e');
      rethrow;
    }
  }

  Future<String> sendMessage(String message) async {
    try {
      final content = Content.text(message);
      final response = await _chat.sendMessage(content);
      
      return response.text ?? 'Sorry, I could not generate a response.';
    } catch (e) {
      print('Error sending message to Gemini: $e');
      return 'Sorry, I encountered an error. Please try again.';
    }
  }

  Future<String> sendMessageWithHistory(
    String message,
    List<Message> messageHistory,
  ) async {
    try {
      // Create a new chat session with history
      final history = messageHistory.map((msg) {
        return Content(
          msg.isUser ? 'user' : 'model',
          [TextPart(msg.text)],
        );
      }).toList();

      final chatWithHistory = _model.startChat(history: history);
      final content = Content.text(message);
      final response = await chatWithHistory.sendMessage(content);

      return response.text ?? 'Sorry, I could not generate a response.';
    } catch (e) {
      print('Error sending message with history: $e');
      return 'Sorry, I encountered an error. Please try again.';
    }
  }

  void resetChat() {
    _chat = _model.startChat();
  }
}