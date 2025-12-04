class ApiConfig {
  // IMPORTANT: Replace YOUR_NEW_API_KEY_HERE with your actual Gemini API key
  // Get your API key from: https://aistudio.google.com/app/apikey
  // Example: 'AIzaSyB4Jml...' (it should start with AIzaSy)
  static const String geminiApiKey = 'AIzaSyCQ8d9xr096tC7NBzi-Xu5WbOpZi8q1grM';
  
  // Model configuration
  // Updated to use the latest Gemini model
  static const String modelName = 'gemini-2.5-flash';
  
  // Validation check
  static bool isConfigured() {
    return geminiApiKey != 'YOUR_NEW_API_KEY_HERE' && 
           geminiApiKey.isNotEmpty &&
           geminiApiKey.startsWith('AIzaSy');
  }
}

