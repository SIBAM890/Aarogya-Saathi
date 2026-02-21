import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/typography.dart';
import '../../../core/services/speech_service.dart';
import '../../../core/providers/health_provider.dart';
import 'package:provider/provider.dart';

class VoiceInputScreen extends StatefulWidget {
  @override
  _VoiceInputScreenState createState() => _VoiceInputScreenState();
}

class _VoiceInputScreenState extends State<VoiceInputScreen> {
  final SpeechService _speechService = SpeechService();
  String _userText = "";
  bool _isListening = false;
  bool _isLoading = false;

  final List<Map<String, String>> _messages = [
    {"sender": "ai", "text": "नमस्ते, मैं आपकी कैसे सहायता कर सकता हूँ?"},
  ];

  @override
  void initState() {
    super.initState();
    _speechService.init();
  }

  Future<void> _processUserVoice() async {
    if (_userText.isEmpty) return;

    setState(() {
      _messages.add({"sender": "user", "text": _userText});
      _isLoading = true;
    });

    final String symptoms = _userText;
    _userText = "";

    try {
      final provider = Provider.of<HealthProvider>(context, listen: false);
      final analysis = await provider.getAIAnalysis(symptoms);

      setState(() {
        _messages.add({
          "sender": "ai",
          "text": "${analysis['analysis']}\n\nSeverity: ${analysis['severity']}"
        });
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _messages.add({"sender": "ai", "text": "Sorry, I'm having trouble connecting. Details: $e"});
        _isLoading = false;
      });
    }
  }

  void _toggleListening() {
    if (_isListening) {
      _speechService.stopListening();
      setState(() => _isListening = false);
      _processUserVoice();
    } else {
      _speechService.startListening((val) {
        setState(() => _userText = val);
      });
      setState(() => _isListening = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(),
                _buildLanguageChips(),
                Expanded(child: _buildChatFeed()),
                const SizedBox(height: 250), // Space for recording button
              ],
            ),
            _buildInteractionHub(),
            _buildBottomNavMock(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
          const Text("Doctor Saathi", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
          const Icon(Icons.info_outline, color: Colors.white54),
        ],
      ),
    );
  }

  Widget _buildLanguageChips() {
    final langs = ["Hindi", "Tamil", "Kannada", "Bengali"];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: langs.map((lang) {
          bool isSelected = lang == "Hindi";
          return Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
              border: isSelected ? null : Border.all(color: Colors.white.withOpacity(0.1)),
              boxShadow: isSelected ? [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)] : null,
            ),
            child: Row(
              children: [
                if (isSelected) const Icon(Icons.check_circle, color: AppColors.primary, size: 18),
                if (isSelected) const SizedBox(width: 8),
                Text(lang, style: TextStyle(color: isSelected ? AppColors.primary : Colors.white70, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildChatFeed() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      itemCount: _messages.length + (_userText.isNotEmpty ? 1 : 0) + (_isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _messages.length && _userText.isNotEmpty) {
          return _buildUserBubble(_userText);
        }
        if (index == _messages.length + (_userText.isNotEmpty ? 1 : 0) && _isLoading) {
          return _buildAIBubble("Thinking...");
        }
        final msg = _messages[index];
        return msg['sender'] == 'ai' ? _buildAIBubble(msg['text']!) : _buildUserBubble(msg['text']!);
      },
    );
  }

  Widget _buildAIBubble(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(0.1))),
            child: const Icon(Icons.smart_toy_outlined, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("AAROGYA SAATHI", style: TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: const BorderRadius.only(topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)), border: Border.all(color: Colors.white.withOpacity(0.1))),
                  child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.4)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildUserBubble(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const SizedBox(width: 40),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text("YOU", style: TextStyle(color: Colors.white60, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16))),
                  child: Text(text, style: const TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.w600, height: 1.4)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: const Icon(Icons.person_outline, color: AppColors.primary, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionHub() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 350,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.transparent, AppColors.backgroundDark.withOpacity(0.8), AppColors.primary],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0, 0.4, 1],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Stack(
              alignment: Alignment.center,
              children: [
                if (_isListening)
                  FadeIn(
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(0.1))),
                    ),
                  ),
                if (_isListening)
                  FadeIn(
                    duration: const Duration(milliseconds: 1000),
                    child: Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(0.05))),
                    ),
                  ),
                GestureDetector(
                  onTap: _toggleListening,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: 40, spreadRadius: 10),
                      ],
                    ),
                    child: Icon(_isListening ? Icons.stop : Icons.mic, color: AppColors.primary, size: 40),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(_isListening ? "बोलिए, हम सुन रहे हैं..." : "Ask me anything...", style: TextStyle(color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w500, letterSpacing: 0.5)),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavMock() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05)))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildNavItem(Icons.home, "HOME", false),
            _buildNavItem(Icons.graphic_eq, "CHECKUP", true),
            _buildNavItem(Icons.history, "RECORDS", false),
            _buildNavItem(Icons.account_circle, "PROFILE", false),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Opacity(
      opacity: isActive ? 1.0 : 0.5,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
