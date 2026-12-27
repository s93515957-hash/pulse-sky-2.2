import 'package:flutter/material.dart';
import '../theme/liquid_glass_theme.dart';
import '../widgets/badmosh_mascot.dart';

class ChatMessageItem {
  final String sender;
  final String text;
  final String time;
  final bool isMe;

  const ChatMessageItem({
    required this.sender,
    required this.text,
    required this.time,
    required this.isMe,
  });
}

class ChatScreen extends StatefulWidget {
  final String handle;

  const ChatScreen({
    super.key,
    this.handle = 'satyam_pulse_01',
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<ChatMessageItem> _messages = const [
    ChatMessageItem(
      sender: 'BADMOSH',
      text: 'Liquid Glass shell live hai. QR pair karke 1-to-1 ping bhejo.',
      time: '07:40',
      isMe: false,
    ),
    ChatMessageItem(
      sender: 'satyam_pulse_01',
      text: 'Aaj ka UI batch clean chal raha hai.',
      time: '07:42',
      isMe: true,
    ),
  ];

  List<ChatMessageItem> _liveMessages = [];

  @override
  void initState() {
    super.initState();
    _liveMessages = List<ChatMessageItem>.from(_messages);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _liveMessages.add(
        ChatMessageItem(
          sender: widget.handle,
          text: text,
          time: 'Now',
          isMe: true,
        ),
      );
      _controller.clear();
    });
  }

  void _openQrSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: LiquidGlassSurface(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.qr_code_2_rounded, size: 96),
                const SizedBox(height: 10),
                Text(
                  'Pair with @${widget.handle}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Scan this QR inside PULSE SKY 2.0 to lock 1-to-1 chat.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Done'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
          child: BadmoshMascotCard(
            mood: BadmoshMood.chatting,
            statusNote: 'Connected as @${widget.handle}',
            onTap: _openQrSheet,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                '1-to-1 Threads',
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _openQrSheet,
                icon: const Icon(Icons.qr_code_scanner_rounded, size: 18),
                label: const Text('QR Pair'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            itemCount: _liveMessages.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _liveMessages[index];
              return Align(
                alignment:
                    item.isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 300),
                  child: LiquidGlassSurface(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: item.isMe
                          ? CrossAxisAlignment.end
                          : CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.sender} · ${item.time}',
                          style: textTheme.labelSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(item.text, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 104),
          child: LiquidGlassSurface(
            radius: LiquidGlassTokens.capsuleRadius,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: const InputDecoration(
                      hintText: 'Message in PULSE SKY...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _sendMessage,
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
