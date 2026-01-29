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

// ✅ XAVFSIZ VERSIYA - API kalitlarni Edge Function dan oladi
// Parametrlardan geminiApiKey va pexelsApiKey OLIB TASHLANDI
Future<PlantInformationStruct?> scannerPlantInformationCopy(
  List<FFUploadedFile> plantImages,
  ScannerMode scannerMode,
  Future<dynamic> Function(String error)? onError,
) async {
  try {
    // Validate images
    if (plantImages.isEmpty) {
      final error = 'No images provided';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    if (scannerMode == ScannerMode.Identify && plantImages.length != 1) {
      final error = 'Identify mode requires exactly 1 image';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    if ((scannerMode == ScannerMode.Diagnose ||
            scannerMode == ScannerMode.Multiple) &&
        plantImages.length != 3) {
      final error = 'Diagnose/Multiple mode requires exactly 3 images';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    // ✅ STEP 1: Get API keys from Edge Function
    print('🔑 Fetching API keys from Supabase Edge Function...');

    final supabaseUrl = 'https://hjrgwzwxoiaeqwjueczd.supabase.co';
    final getKeysUrl = '$supabaseUrl/functions/v1/get-api-keys';

    final keysResponse = await http.get(
      Uri.parse(getKeysUrl),
      headers: {
        'Content-Type': 'application/json',
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imhqcmd3end4b2lhZXF3anVlY3pkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg0NDcxNjAsImV4cCI6MjA4NDAyMzE2MH0.uLp-9zdGVgZSfrzICu6J6c_J6bE5qpqjVCI1oOLDJfk',
      },
    );

    if (keysResponse.statusCode != 200) {
      final error = 'Failed to fetch API keys: ${keysResponse.statusCode}';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    final keysData = jsonDecode(keysResponse.body);
    final geminiApiKey = keysData['geminiApiKey'] as String;
    final pexelsApiKey = keysData['pexelsApiKey'] as String;

    print('✅ API keys loaded successfully');

    // Convert images to base64
    List<Map<String, dynamic>> imageParts = [];
    for (var plantImage in plantImages) {
      final bytes = plantImage.bytes;
      if (bytes == null || bytes.isEmpty) continue;

      final base64Image = base64Encode(bytes);
      String mimeType = 'image/jpeg';
      if (plantImage.name != null) {
        final nameLower = plantImage.name!.toLowerCase();
        if (nameLower.endsWith('.png')) {
          mimeType = 'image/png';
        } else if (nameLower.endsWith('.webp')) {
          mimeType = 'image/webp';
        } else if (nameLower.endsWith('.gif')) {
          mimeType = 'image/gif';
        }
      }

      imageParts.add({
        'inline_data': {
          'mime_type': mimeType,
          'data': base64Image,
        }
      });
    }

    if (imageParts.isEmpty) {
      final error = 'No valid images to process';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    // Build prompt based on scanner mode
    String promptText = '';
    if (scannerMode == ScannerMode.Identify) {
      promptText = '''Analyze this image carefully.

CRITICAL: First verify that this image contains a PLANT or FLOWER. If the image shows anything else (person, animal, object, food, etc.), respond with ONLY this JSON:
{
  "error": "not_a_plant",
  "message": "This image does not appear to contain a plant or flower. Please upload a clear photo of a plant."
}

If it IS a plant or flower, identify it and provide complete information.''';
    } else if (scannerMode == ScannerMode.Diagnose) {
      promptText = '''Analyze these 3 images carefully.

CRITICAL: First verify that ALL images contain the SAME PLANT or FLOWER. If any image shows something else or different plants, respond with ONLY this JSON:
{
  "error": "not_a_plant",
  "message": "Please ensure all images show the same plant from different angles."
}

If all images show the same plant, identify it and diagnose any issues.''';
    } else if (scannerMode == ScannerMode.Multiple) {
      promptText = '''Analyze these 3 images carefully.

CRITICAL: First verify that ALL images contain the SAME PLANT or FLOWER. If any image shows something else or different plants, respond with ONLY this JSON:
{
  "error": "not_a_plant",
  "message": "Please ensure all images show the same plant from different angles."
}

If all images show the same plant, provide complete identification and care information.''';
    }

    List<Map<String, dynamic>> contentParts = [];
    contentParts.addAll(imageParts);
    contentParts.add({
      'text': '''$promptText

Return ONLY valid JSON with this exact structure (no markdown, no explanation, no code blocks):

{
  "name": "Common name of the plant (e.g., Monstera)",
  "description": "Scientific name (e.g., Monstera Deliciosa)",
  "labels": ["🌿 Tropical", "🐾 Pet-toxic", "🌱 Easy Care", "💧 Moderate Water"],
  
   "overview": {
    "WateringNeeds": {
      "mainDescription": "Water when top 2-3cm of soil is dry. Check weekly.",
      "negative": "Detailed potential issues with overwatering (2-3 sentences)",
      "about": [
        {
          "title": "Clear instruction title (one sentence)",
          "list": ["Actionable tip 1", "Actionable tip 2", "Actionable tip 3"]
        },
        {
          "title": "Second instruction title",
          "list": ["Actionable tip 1", "Actionable tip 2", "Actionable tip 3"]
        }
      ]
    },
    "Fertilizing": {
      "mainDescription": "Balanced NPK fertilizer (10-10-10) every 2-4 weeks during growing season.",
      "negative": "Over-fertilizing issues (2-3 sentences)",
      "about": [
        {
          "title": "Feeding schedule guidance",
          "list": ["Tip 1", "Tip 2", "Tip 3"]
        },
        {
          "title": "Fertilizer type guidance",
          "list": ["Tip 1", "Tip 2", "Tip 3"]
        }
      ]
    },
    "LightRequirement": {
      "mainDescription": "Bright indirect light. 4-6 hours daily. Avoid direct afternoon sun.",
      "negative": "Light issues (2-3 sentences)",
      "about": [
        {"title": "Optimal light conditions", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Adapting to home lighting", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    },
    "Humidity": {
      "mainDescription": "Moderate humidity: 40-60%. Mist leaves 2-3 times weekly.",
      "negative": "Low humidity issues (2-3 sentences)",
      "about": [
        {"title": "Humidity requirements", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Increasing humidity", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    },
    "TemperatureRange": {
      "mainDescription": "Ideal: 18-24°C (64-75°F). Minimum 13°C (55°F).",
      "negative": "Temperature stress issues (2-3 sentences)",
      "about": [
        {"title": "Ideal temperature range", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Temperature protection", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    },
    "SoilType": {
      "mainDescription": "Well-draining potting mix. pH 6.0-7.0. Add perlite for drainage.",
      "negative": "Wrong soil issues (2-3 sentences)",
      "about": [
        {"title": "Soil mix requirements", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Matching soil to habitat", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    },
    "PotDrainage": {
      "mainDescription": "Pot diameter: 15-25cm. Must have drainage holes. Use saucer beneath.",
      "negative": "Poor drainage issues (2-3 sentences)",
      "about": [
        {"title": "Drainage hole requirements", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Drainage layer setup", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    },
    "PruningNeeds": {
      "mainDescription": "Prune dead/yellow leaves. Trim overgrown stems in spring.",
      "negative": "Neglecting pruning issues (2-3 sentences)",
      "about": [
        {"title": "Regular pruning guidance", "list": ["Tip 1", "Tip 2", "Tip 3"]},
        {"title": "Proper pruning technique", "list": ["Tip 1", "Tip 2", "Tip 3"]}
      ]
    }
  },

  "careplan": {
    "Watering": {
      "Repeat": "Everyweek",
      "CustomRepeat": { "Value": 1, "Type": "week" },
      "Time": "09:00:00"
    },
    "Fertilize": {
      "Repeat": "Everymonth",
      "CustomRepeat": { "Value": 2, "Type": "month" },
      "Time": "10:00:00"
    },
    "Repotting": {
      "Repeat": "Custom",
      "CustomRepeat": { "Value": 1, "Type": "year" },
      "Time": "10:00:00"
    },
    "Pruning": {
      "Repeat": "Custom",
      "CustomRepeat": { "Value": 3, "Type": "month" },
      "Time": "10:00:00"
    },
    "Humidity": {
      "Repeat": "Everyday",
      "CustomRepeat": { "Value": 1, "Type": "day" },
      "Time": "08:00:00"
    },
    "Soilcheck": {
      "Repeat": "Everyweek",
      "CustomRepeat": { "Value": 2, "Type": "week" },
      "Time": "10:00:00"
    }
  },

  "images": ["url1", "url2", "url3"],

  "disease": [
    {
      "image": "https://example.com/disease.jpg",
      "title": "Yellow Leaves",
      "description": "Detailed 2-3 sentence description",
      "nagitive": "Consequences if untreated (2-3 sentences)",
      "fix": "1. Step one\\n2. Step two\\n3. Step three\\n4. Step four\\n5. Step five"
    },
    {
      "image": "https://example.com/disease2.jpg",
      "title": "Brown Tips",
      "description": "Detailed description",
      "nagitive": "Consequences",
      "fix": "Numbered steps separated by \\\\n"
    },
    {
      "image": "https://example.com/disease3.jpg",
      "title": "Root Rot",
      "description": "Detailed description",
      "nagitive": "Consequences",
      "fix": "Numbered steps"
    },
    {
      "image": "https://example.com/disease4.jpg",
      "title": "Common Pests",
      "description": "Detailed description",
      "nagitive": "Consequences",
      "fix": "Numbered steps"
    }
  ]
}

CRITICAL: Provide EXACTLY 4 disease items with realistic, actionable information.'''
    });

    // ✅ STEP 2: Call Gemini API - FAQAT BITTA MODEL
    print('📡 Calling Gemini API...');

    final response = await http.post(
      Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-exp:generateContent?key=$geminiApiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {'parts': contentParts}
        ],
        'generationConfig': {
          'temperature': 0.4,
          'topK': 32,
          'topP': 1,
          'maxOutputTokens': 8192,
        }
      }),
    );

    if (response.statusCode != 200) {
      final error = 'AI analysis failed: ${response.statusCode}';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    final data = jsonDecode(response.body);
    final candidates = data['candidates'] as List<dynamic>;
    if (candidates.isEmpty) {
      final error = 'No AI response received';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    final content = candidates[0]['content'];
    final parts = content['parts'] as List<dynamic>;
    if (parts.isEmpty) {
      final error = 'Empty AI response';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    String textResponse = parts[0]['text'] as String;
    String cleanJson = textResponse.trim();

    // Clean markdown
    if (cleanJson.startsWith('```json')) {
      cleanJson = cleanJson.substring(7);
    } else if (cleanJson.startsWith('```')) {
      cleanJson = cleanJson.substring(3);
    }

    if (cleanJson.endsWith('```')) {
      cleanJson = cleanJson.substring(0, cleanJson.length - 3);
    }

    cleanJson = cleanJson.trim();

    // Parse JSON
    final plantData = jsonDecode(cleanJson) as Map<String, dynamic>;

    // Check if not a plant
    if (plantData.containsKey('error')) {
      final errorMessage = plantData['message'] as String;
      if (onError != null) await onError(errorMessage);
      throw Exception(errorMessage);
    }

    // Validate required fields
    if (!plantData.containsKey('name') ||
        !plantData.containsKey('overview') ||
        !plantData.containsKey('careplan') ||
        !plantData.containsKey('disease')) {
      final error = 'Invalid AI response format - missing required fields';
      if (onError != null) await onError(error);
      throw Exception(error);
    }

    final plantName = plantData['name'] as String;

    // ✅ STEP 3: Fetch plant images from Pexels
    print('🖼️ Fetching images from Pexels...');
    List<String> imageUrls = [];
    try {
      final searchQuery = Uri.encodeComponent('$plantName plant');
      final pexelsResponse = await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=$searchQuery&per_page=6&orientation=portrait'),
        headers: {'Authorization': pexelsApiKey},
      );

      if (pexelsResponse.statusCode == 200) {
        final pexelsData = jsonDecode(pexelsResponse.body);
        final photos = pexelsData['photos'] as List<dynamic>;
        if (photos.isNotEmpty) {
          imageUrls =
              photos.map((photo) => photo['src']['large'] as String).toList();
        }
      }
    } catch (e) {
      print('Pexels API error: $e');
    }

    // Fallback image
    if (imageUrls.isEmpty) {
      imageUrls = [
        'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=800&q=80'
      ];
    }

    // Build structures
    final overviewData = plantData['overview'] as Map<String, dynamic>;
    final plantOverview = PlantOverviewStruct(
      wateringNeeds: _buildPlantAbout(overviewData['WateringNeeds']),
      fertilizing: _buildPlantAbout(overviewData['Fertilizing']),
      lightRequirement: _buildPlantAbout(overviewData['LightRequirement']),
      humidity: _buildPlantAbout(overviewData['Humidity']),
      temperatureRange: _buildPlantAbout(overviewData['TemperatureRange']),
      soilType: _buildPlantAbout(overviewData['SoilType']),
      potDrainage: _buildPlantAbout(overviewData['PotDrainage']),
      pruningNeeds: _buildPlantAbout(overviewData['PruningNeeds']),
    );

    final carePlanData = plantData['careplan'] as Map<String, dynamic>;
    final plantCarePlan = PlantCarePlanStruct(
      watering: _buildCarePlanItem(carePlanData['Watering']),
      fertilize: _buildCarePlanItem(carePlanData['Fertilize']),
      repotting: _buildCarePlanItem(carePlanData['Repotting']),
      pruning: _buildCarePlanItem(carePlanData['Pruning']),
      humidity: _buildCarePlanItem(carePlanData['Humidity']),
      soilcheck: _buildCarePlanItem(carePlanData['Soilcheck']),
    );

    final diseaseList =
        await _buildDiseaseList(plantData['disease'], pexelsApiKey);

    print('✅ Plant scan completed successfully');

    return PlantInformationStruct(
      name: plantName,
      description: plantData['description'] as String,
      labels: (plantData['labels'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      overview: plantOverview,
      careplan: plantCarePlan,
      images: imageUrls,
      disease: diseaseList,
    );
  } catch (e, stackTrace) {
    final error = 'Unexpected error: $e';
    print('Error: $error\nStack trace: $stackTrace');
    if (onError != null) await onError(error);
    return null;
  }
}

Future<List<PlantDiseaseItemStruct>> _buildDiseaseList(
  List<dynamic> diseaseData,
  String pexelsApiKey,
) async {
  List<PlantDiseaseItemStruct> diseaseList = [];

  for (var item in diseaseData) {
    String diseaseTitle = item['title'] as String;
    String imageUrl = item['image'] as String;

    // Fetch real image from Pexels
    try {
      String searchTerm = diseaseTitle.toLowerCase();

      // Smart search term mapping
      if (searchTerm.contains('yellow')) {
        searchTerm = 'plant yellow leaves disease';
      } else if (searchTerm.contains('brown')) {
        searchTerm = 'plant brown tips leaves';
      } else if (searchTerm.contains('rot')) {
        searchTerm = 'plant root rot disease';
      } else if (searchTerm.contains('pest') ||
          searchTerm.contains('mite') ||
          searchTerm.contains('aphid') ||
          searchTerm.contains('bug')) {
        searchTerm = 'plant pest insect damage';
      } else if (searchTerm.contains('mold') ||
          searchTerm.contains('fungus') ||
          searchTerm.contains('mildew')) {
        searchTerm = 'plant mold fungus disease';
      } else if (searchTerm.contains('wilt')) {
        searchTerm = 'plant wilting drooping';
      } else if (searchTerm.contains('spot')) {
        searchTerm = 'plant leaf spot disease';
      } else if (searchTerm.contains('curl')) {
        searchTerm = 'plant leaf curl disease';
      } else if (searchTerm.contains('black')) {
        searchTerm = 'plant black spot disease';
      } else {
        searchTerm = 'plant disease damage';
      }

      final searchQuery = Uri.encodeComponent(searchTerm);
      final pexelsResponse = await http.get(
        Uri.parse(
            'https://api.pexels.com/v1/search?query=$searchQuery&per_page=1&orientation=portrait'),
        headers: {'Authorization': pexelsApiKey},
      );

      if (pexelsResponse.statusCode == 200) {
        final pexelsData = jsonDecode(pexelsResponse.body);
        final photos = pexelsData['photos'] as List<dynamic>;
        if (photos.isNotEmpty) {
          imageUrl = photos[0]['src']['large'] as String;
        }
      }
    } catch (e) {
      print('Pexels error for "$diseaseTitle": $e');
      // Keep placeholder if Pexels fails
    }

    diseaseList.add(PlantDiseaseItemStruct(
      image: imageUrl,
      title: diseaseTitle,
      description: item['description'] as String,
      nagitive: item['nagitive'] as String,
      fix: item['fix'] as String,
    ));
  }

  return diseaseList;
}

PlantAboutStruct _buildPlantAbout(Map<String, dynamic> data) {
  return PlantAboutStruct(
    mainDescription: data['mainDescription'] as String,
    negative: data['negative'] as String,
    about: (data['about'] as List<dynamic>)
        .map((item) => PlantSectionsStruct(
              title: item['title'] as String,
              list: (item['list'] as List<dynamic>)
                  .map((e) => e as String)
                  .toList(),
            ))
        .toList(),
  );
}

PlantCarePlanItemStruct _buildCarePlanItem(Map<String, dynamic> data) {
  final customRepeat = data['CustomRepeat'] as Map<String, dynamic>;
  final timeString = data['Time'] as String;
  final repeatString = data['Repeat'] as String;

  // Parse time
  final timeParts = timeString.split(':');
  final now = DateTime.now();
  final timeOnly = DateTime(
    now.year,
    now.month,
    now.day,
    int.parse(timeParts[0]),
    int.parse(timeParts[1]),
    timeParts.length > 2 ? int.parse(timeParts[2]) : 0,
  );

  // Convert RepeatType enum
  RepeatType repeatEnum;
  switch (repeatString) {
    case 'Everyday':
      repeatEnum = RepeatType.Everyday;
      break;
    case 'Everyweek':
      repeatEnum = RepeatType.Everyweek;
      break;
    case 'Everymonth':
      repeatEnum = RepeatType.Everymonth;
      break;
    case 'Custom':
      repeatEnum = RepeatType.Custom;
      break;
    default:
      repeatEnum = RepeatType.Everyday;
  }

  // Convert TimeType enum
  TimeType typeEnum;
  switch ((customRepeat['Type'] as String).toLowerCase()) {
    case 'day':
      typeEnum = TimeType.day;
      break;
    case 'week':
      typeEnum = TimeType.week;
      break;
    case 'month':
      typeEnum = TimeType.month;
      break;
    case 'year':
      typeEnum = TimeType.year;
      break;
    default:
      typeEnum = TimeType.day;
  }

  return PlantCarePlanItemStruct(
    repeat: repeatEnum,
    customRepeat: RepeatStruct(
      value: (customRepeat['Value'] as num).toInt(),
      type: typeEnum,
    ),
    time: timeOnly,
  );
}
