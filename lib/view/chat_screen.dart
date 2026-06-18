import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/chat_view_model.dart';
import '../constants/colors.dart';
import '../constants/app_styles.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ChatViewModel>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.2),
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: 1.5),
              ),
              child: const Icon(Icons.mosque_rounded, color: AppColors.gold, size: 18),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nashra AI',
                    style: AppTextStyles.bodyMedium(Colors.white)),
                Text('Asisten Islam Online',
                    style: AppTextStyles.caption(Colors.white.withValues(alpha: 0.6))),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline_rounded, color: AppColors.gold.withValues(alpha: 0.8)),
            onPressed: () => _showInfo(context),
          ),
        ],
      ),
      body: Column(
        children: [
          if (vm.messages.isEmpty) _buildWelcomeBanner(),
          Expanded(
            child: ListView.builder(
              controller: vm.scrollController,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              itemCount: vm.messages.length,
              itemBuilder: (_, i) {
                final msg = vm.messages[i];
                final isUser = msg['role'] == 'user';
                return _buildBubble(msg['message']!, isUser);
              },
            ),
          ),
          if (vm.isLoading)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                  child: _TypingIndicator(),
                ),
              ),
            ),
          _buildInputBar(vm),
        ],
      ),
    );
  }

  Widget _buildWelcomeBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: AppColors.headerGradient),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
        boxShadow: AppShadows.elevated,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gold.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mosque_rounded, color: AppColors.gold, size: 32),
          ),
          const SizedBox(height: 12),
          Text("Assalamu'alaikum!",
              style: AppTextStyles.heading3(Colors.white),
              textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(
            'Saya Nashra AI, asisten Islam Anda.\nTanyakan tentang sholat, Al-Quran, doa, atau informasi Islam lainnya.',
            style: AppTextStyles.bodySmall(Colors.white.withValues(alpha: 0.6)),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              'Cara sholat Subuh?',
              'Doa sebelum makan?',
              'Apa itu Lailatul Qadr?',
            ].map((q) => GestureDetector(
              onTap: () {
                _controller.text = q;
                _sendMessage();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
                ),
                child: Text(q, style: AppTextStyles.caption(AppColors.goldSoft)),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(String message, bool isUser) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: AppColors.headerGradient),
              ),
              child: const Icon(Icons.mosque_rounded, color: AppColors.gold, size: 14),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                gradient: isUser
                    ? const LinearGradient(colors: AppColors.headerGradient)
                    : null,
                color: isUser ? null : AppColors.surface,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: isUser
                      ? const Radius.circular(16)
                      : const Radius.circular(4),
                  bottomRight: isUser
                      ? const Radius.circular(4)
                      : const Radius.circular(16),
                ),
                boxShadow: AppShadows.soft,
              ),
              child: Text(
                message,
                style: AppTextStyles.body(
                  isUser ? Colors.white : AppColors.textDark,
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withValues(alpha: 0.15),
              ),
              child: const Icon(Icons.person_rounded, color: AppColors.gold, size: 16),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInputBar(ChatViewModel vm) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(AppRadius.xl),
                border: Border.all(color: AppColors.creamDark),
              ),
              child: TextField(
                controller: _controller,
                maxLines: null,
                style: AppTextStyles.body(AppColors.textDark),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
                decoration: InputDecoration(
                  hintText: 'Tanya tentang Islam...',
                  hintStyle: AppTextStyles.body(AppColors.textLight),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: vm.isLoading ? null : _sendMessage,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: vm.isLoading
                    ? null
                    : const LinearGradient(colors: AppColors.headerGradient),
                color: vm.isLoading ? AppColors.textLight : null,
                shape: BoxShape.circle,
                boxShadow: vm.isLoading ? [] : AppShadows.elevated,
              ),
              child: Icon(
                Icons.send_rounded,
                color: vm.isLoading ? Colors.white54 : AppColors.gold,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    context.read<ChatViewModel>().sendMessage(text);
    _controller.clear();
  }

  void _showInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg)),
        title: Text('Tentang Nashra AI',
            style: AppTextStyles.heading3(Colors.white)),
        content: Text(
          'Nashra AI hanya menjawab pertanyaan seputar:\n'
          '• Sholat & Ibadah\n'
          '• Al-Quran & Tafsir\n'
          '• Doa-doa Islam\n'
          '• Sejarah Islam\n'
          '• Kehidupan Muslim\n\n'
          'Pertanyaan di luar topik Islam akan ditolak dengan sopan.',
          style: AppTextStyles.body(Colors.white.withValues(alpha: 0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Mengerti', style: AppTextStyles.bodyMedium(AppColors.gold)),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
        3,
        (i) => AnimationController(
            vsync: this, duration: const Duration(milliseconds: 400))
          ..repeat(reverse: true,
              period: Duration(milliseconds: 400 + i * 150)));
    _animations = _controllers
        .map((c) => Tween<double>(begin: 0, end: 6)
            .animate(CurvedAnimation(parent: c, curve: Curves.easeInOut)))
        .toList();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        return AnimatedBuilder(
          animation: _animations[i],
          builder: (_, __) => Container(
            width: 8,
            height: 8,
            margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
            transform: Matrix4.translationValues(0, -_animations[i].value, 0),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold,
            ),
          ),
        );
      }),
    );
  }
}