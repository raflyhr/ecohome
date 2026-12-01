import 'package:flutter/material.dart';
import 'package:ecohome/screens/voice_assistant_screen.dart';
import 'package:ecohome/theme/app_colors.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      isUser: true,
      text: 'Apakah udara di kamar saya aman?',
    ),
    const _ChatMessage(
      isUser: false,
      text:
          'Berdasarkan pembacaan sensor terbaru, nilai MQ-135 berada pada 680 ADC. Kondisi masih berada di bawah ambang peringatan.',
      card: _EmbeddedCardData(
        icon: Icons.air_rounded,
        label: 'MQ-135 · Gas',
        value: '680 ADC',
        badge: 'Aman',
      ),
    ),
    const _ChatMessage(
      isUser: true,
      text: 'Matikan lampu kamar.',
    ),
    const _ChatMessage(
      isUser: false,
      text: 'Lampu kamar telah dimatikan.',
      actionCard: _ActionCardData(
        icon: Icons.lightbulb_outline_rounded,
        title: 'Lampu Kamar · Dimatikan',
      ),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String rawText) {
    final text = rawText.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(isUser: true, text: text));
      _messages.add(_buildAutoReply(text));
    });
    _controller.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  _ChatMessage _buildAutoReply(String prompt) {
    final lower = prompt.toLowerCase();
    if (lower.contains('kelembapan')) {
      return const _ChatMessage(
        isUser: false,
        text: 'Kelembapan kamar saat ini 62% dan suhu 28.4 °C (status Stabil).',
        card: _EmbeddedCardData(
          icon: Icons.water_drop_outlined,
          label: 'DHT11 · Kelembapan',
          value: '62%',
          badge: 'Normal',
        ),
      );
    }
    if (lower.contains('kipas')) {
      return const _ChatMessage(
        isUser: false,
        text: 'Kipas Kamar Utama telah dinyalakan.',
        actionCard: _ActionCardData(
          icon: Icons.air_rounded,
          title: 'Kipas · Menyala',
        ),
      );
    }
    if (lower.contains('tren')) {
      return const _ChatMessage(
        isUser: false,
        text:
            'Dalam 24 jam terakhir, gas stabil di rentang 640–720 ADC dan cahaya berada pada 420 ADC.',
      );
    }
    return const _ChatMessage(
      isUser: false,
      text:
          'Semua sensor di Kamar Utama dalam kondisi normal. Ada perangkat lain yang ingin diatur?',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: _messages.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _ChatBubble(message: _messages[index]),
            ),
          ),
          _buildQuickChips(),
          const SizedBox(height: 10),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        // Replacement for Figma placeholder avatar + online dot
        SizedBox(
          width: 38,
          height: 38,
          child: Stack(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.pillBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  size: 18,
                  color: AppColors.darkGreen,
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.onlineDot,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Echo Assistant',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: AppColors.onlineDot,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Online · siap membantu',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 9.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
          ),
          child: const Icon(
            Icons.more_horiz_rounded,
            color: AppColors.textPrimary,
            size: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickChips() {
    const chips = [
      (icon: Icons.water_drop_outlined, label: 'Cek kelembapan'),
      (icon: Icons.air_rounded, label: 'Nyalakan kipas'),
      (icon: Icons.show_chart_rounded, label: 'Tren 24 jam'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: chips.map((chip) {
          return Padding(
            padding: const EdgeInsets.only(right: 7),
            child: GestureDetector(
              onTap: () => _sendMessage(chip.label),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      chip.icon,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      chip.label,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      height: 52,
      padding: const EdgeInsets.only(left: 16, right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkGreen.withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: _sendMessage,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12,
              ),
              decoration: const InputDecoration(
                hintText: 'Tanya Echo apa saja…',
                hintStyle: TextStyle(
                  color: Color(0xFF9AAA95),
                  fontSize: 11.5,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const VoiceAssistantScreen(),
                ),
              );
            },
            child: Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: AppColors.pillBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.mic_none_rounded,
                size: 17,
                color: AppColors.darkGreen,
              ),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => _sendMessage(_controller.text),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: AppColors.darkGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_upward_rounded,
                size: 17,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    if (message.isUser) {
      return Align(
        alignment: Alignment.centerRight,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.78,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: AppColors.darkGreen,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Text(
              message.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11.5,
                height: 1.48,
              ),
            ),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.80,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomLeft: Radius.circular(6),
              bottomRight: Radius.circular(18),
            ),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                message.text,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 11.5,
                  height: 1.57,
                ),
              ),
              if (message.card != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F9F2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        message.card!.icon,
                        size: 15,
                        color: AppColors.darkGreen,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              message.card!.label,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              message.card!.value,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.statusPillBackground,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          message.card!.badge,
                          style: const TextStyle(
                            color: AppColors.darkGreen,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (message.actionCard != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F9F2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        message.actionCard!.icon,
                        size: 14,
                        color: AppColors.darkGreen,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          message.actionCard!.title,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 13,
                        color: AppColors.accentGreen,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.isUser,
    required this.text,
    this.card,
    this.actionCard,
  });

  final bool isUser;
  final String text;
  final _EmbeddedCardData? card;
  final _ActionCardData? actionCard;
}

class _EmbeddedCardData {
  const _EmbeddedCardData({
    required this.icon,
    required this.label,
    required this.value,
    required this.badge,
  });

  final IconData icon;
  final String label;
  final String value;
  final String badge;
}

class _ActionCardData {
  const _ActionCardData({
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;
}
