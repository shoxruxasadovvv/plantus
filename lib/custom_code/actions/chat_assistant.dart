// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

// FlutterFlow Custom Action
// Input parameters:
// - userMessage (String) - User's text message/question
// - userPhoto (FFUploadedFile?) - Optional image from user
// - conversationHistory (List<MessagesStruct>) - Previous conversation messages for context
// - geminiApiKey (String) - Your Gemini API key
// Output: MessagesStruct (AI's response)

Future<MessagesStruct?> chatAssistant(
  String userMessage,
  FFUploadedFile? userPhoto,
  List<MessagesStruct> conversationHistory,
  String geminiApiKey,
) async {
  try {
    // Validate input
    if (userMessage.trim().isEmpty && userPhoto == null) {
      print('Error: No message or photo provided');
      return null;
    }

    // Build conversation history for context
    List<Map<String, dynamic>> contents = [];

    // Add previous messages for context (limit to last 10 messages for performance)
    final recentHistory = conversationHistory.length > 10
        ? conversationHistory.sublist(conversationHistory.length - 10)
        : conversationHistory;

    for (var msg in recentHistory) {
      final role = msg.whom == MessageType.user ? 'user' : 'model';
      contents.add({
        'role': role,
        'parts': [
          {'text': msg.message ?? ''}
        ]
      });
    }

    // Build current message parts
    List<Map<String, dynamic>> currentParts = [];

    // Add image if provided
    if (userPhoto != null &&
        userPhoto.bytes != null &&
        userPhoto.bytes!.isNotEmpty) {
      final base64Image = base64Encode(userPhoto.bytes!);

      // Determine image MIME type
      String mimeType = 'image/jpeg';
      if (userPhoto.name != null) {
        if (userPhoto.name!.toLowerCase().endsWith('.png')) {
          mimeType = 'image/png';
        } else if (userPhoto.name!.toLowerCase().endsWith('.webp')) {
          mimeType = 'image/webp';
        } else if (userPhoto.name!.toLowerCase().endsWith('.gif')) {
          mimeType = 'image/gif';
        }
      }

      currentParts.add({
        'inline_data': {
          'mime_type': mimeType,
          'data': base64Image,
        }
      });
    }

    // Add text message
    currentParts.add({
      'text': userMessage.trim(),
    });

    // Add current user message to contents
    contents.add({
      'role': 'user',
      'parts': currentParts,
    });

    // System instruction to keep AI focused on plants and flowers
    final systemInstruction =
        '''You are a helpful and knowledgeable plant care assistant. Your expertise is exclusively in:
- Plant identification and care
- Flower gardening and maintenance
- Indoor and outdoor plant health
- Soil, watering, fertilizing, and pruning advice
- Plant diseases and pest control
- Botanical information and plant science
- Garden design and landscaping with plants

CRITICAL RULES:
1. ONLY answer questions related to plants, flowers, gardening, and botany
2. If asked about anything outside this domain (math, general knowledge, coding, etc.), politely redirect the conversation back to plants
3. Be helpful, friendly, and provide detailed, accurate plant care advice
4. If you're not sure about something plant-related, be honest and suggest consulting a local expert
5. When given plant images, analyze them carefully and provide specific care advice

Example redirects for off-topic questions:
- Math question: "I'm a plant care specialist, so I focus on helping with plants and flowers! Do you have any gardening questions I can help with?"
- General knowledge: "That's outside my area of expertise. I specialize in plant care and gardening. Is there anything about your plants or garden I can help you with?"
- Tech questions: "I'm here to help with plant-related questions! Do you need advice on caring for any plants?"

Always stay professional, friendly, and focused on plants and flowers.''';

    // Call Gemini API
    final response = await http.post(
      Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-exp:generateContent?key=$geminiApiKey'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'contents': contents,
        'systemInstruction': {
          'parts': [
            {'text': systemInstruction}
          ]
        },
        'generationConfig': {
          'temperature': 0.7,
          'topK': 40,
          'topP': 0.95,
          'maxOutputTokens': 2048,
        },
        'safetySettings': [
          {
            'category': 'HARM_CATEGORY_HARASSMENT',
            'threshold': 'BLOCK_MEDIUM_AND_ABOVE'
          },
          {
            'category': 'HARM_CATEGORY_HATE_SPEECH',
            'threshold': 'BLOCK_MEDIUM_AND_ABOVE'
          },
          {
            'category': 'HARM_CATEGORY_SEXUALLY_EXPLICIT',
            'threshold': 'BLOCK_MEDIUM_AND_ABOVE'
          },
          {
            'category': 'HARM_CATEGORY_DANGEROUS_CONTENT',
            'threshold': 'BLOCK_MEDIUM_AND_ABOVE'
          },
        ],
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // Extract text from Gemini response
      final candidates = data['candidates'] as List<dynamic>?;
      if (candidates == null || candidates.isEmpty) {
        print('Error: No candidates in response');
        return _createErrorResponse(
            'Sorry, I couldn\'t generate a response. Please try again.');
      }

      final content = candidates[0]['content'];
      final parts = content['parts'] as List<dynamic>?;
      if (parts == null || parts.isEmpty) {
        print('Error: No parts in content');
        return _createErrorResponse(
            'Sorry, I couldn\'t generate a response. Please try again.');
      }

      String aiResponse = parts[0]['text'] as String? ?? '';

      if (aiResponse.trim().isEmpty) {
        return _createErrorResponse(
            'I didn\'t quite catch that. Could you rephrase your question about plants?');
      }

      // Create MessagesStruct for AI response
      return MessagesStruct(
        message: aiResponse.trim(),
        whom: MessageType.ai,
        created: DateTime.now(),
        photo: null, // AI doesn't send photos in response
        hasPhoto: false,
      );
    } else {
      print('Gemini API error: ${response.statusCode}');
      print('Response body: ${response.body}');
      return _createErrorResponse(
          'I\'m having trouble connecting right now. Please try again in a moment.');
    }
  } catch (e, stackTrace) {
    print('Error in chatWithPlantAssistant: $e');
    print('Stack trace: $stackTrace');
    return _createErrorResponse(
        'Oops! Something went wrong. Please try asking your question again.');
  }
}

// Helper function to create error response
MessagesStruct _createErrorResponse(String errorMessage) {
  return MessagesStruct(
    message: errorMessage,
    whom: MessageType.ai,
    created: DateTime.now(),
    photo: null,
    hasPhoto: false,
  );
}
