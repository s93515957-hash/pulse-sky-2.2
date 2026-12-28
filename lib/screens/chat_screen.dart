import 'package:flutter/material.dart';
import '../widgets/chat_contact_sheet.dart';
import '../widgets/chat_media_sheet.dart';
import '../widgets/liquid_glass_card.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatProfile {
  final String name;
  final String handle;
  final String status;
  final String city;
  final bool isGroup;

  const _ChatProfile({
    required this.name,
    required this.handle,
    required this.status,
    required this.city,
    this.isGroup = false,
  });
}

class _ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  const _ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _messagesScrollController = ScrollController();

  final List<_ChatProfile> _profiles = const [
    _ChatProfile(
      name: 'Aarav',
      handle: '@aarav_run',
      status: 'Tempo 4:45/km • Active today',
      city: 'Itarsi',
    ),
    _ChatProfile(
      name: 'Pulse Crew',
      handle: 'Group • 6 members',
      status: 'Sunday 10K Liquid Glass Run',
      city: 'Bhopal / MP',
      isGroup: true,
    ),
    _ChatProfile(
      name: 'Meera',
      handle: '@meera_pace',
      status: 'Recovery jog • Watch synced',
      city: 'Indore',
    ),
  ];

  final List<ChatMediaItem> _mediaItems = const [
    ChatMediaItem(title: 'Morning Route', tag: 'GPS Map', time: 'Today'),
    ChatMediaItem(title: 'BADMOSH Badge', tag: 'Sticker', time: 'Yesterday'),
    ChatMediaItem(title: 'Track Split', tag: 'Photo', time: '2d ago'),
    ChatMediaItem(title: 'Sunset Finish', tag: 'Photo', time: '4d ago'),
  ];

  int _selectedProfileIndex = 0;

  final Map<int, List<_ChatMessage>> _conversations = {
    0: [
      const _ChatMessage(
        text: "Hey! Ready for today's session?",
        isMe: false,
        time: '06:12',
      ),
      const _ChatMessage(
        text: 'Yes, Liquid Glass UI looks super clean.',
        isMe: true,
        time: '06:13',
      ),
    ],
    1: [
      const _ChatMessage(
        text: 'Crew check-in: 5K warm-up at 6:00 AM sharp.',
        isMe: false,
        time: '05:40',
      ),
      const _ChatMessage(
        text: 'Count me in with PULSE SKY 2.0.',
        isMe: true,
        time: '05:45',
      ),
    ],
    2: [
      const _ChatMessage(
        text: 'How did your watch sync feel after the run?',
        isMe: false,
        time: 'Yesterday',
      ),
    ],
  };

  @override
  void dispose() {
    _messageController.dispose();
    _messagesScrollController.dispose();
    super.dispose();
  }

  List<_ChatMessage> get _currentMessages {
    return _conversations.putIfAbsent(_selectedProfileIndex, () => []);
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _currentMessages.add(
        _ChatMessage(text: text, isMe: true, time: 'Now'),
      );
      _messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_messagesScrollController.hasClients) return;
      _messagesScrollController.animateTo(
        _messagesScrollController.position.maxScrollExtent + 120,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _openQrPairingSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final scheme = Theme.of(sheetContext).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: LiquidGlassCard(
            borderRadius: 28,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.qr_code_2_rounded, size: 96, color: scheme.primary),
                const SizedBox(height: 10),
                const Text(
                  'satyam_pulse_01',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  'Scan to connect on PULSE SKY 2.0',
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openContactDetailsSheet(_ChatProfile profile) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChatContactSheet(
        name: profile.name,
        handle: profile.handle,
        status: profile.status,
        city: profile.city,
        isGroup: profile.isGroup,
      ),
    );
  }

  void _openMediaGallerySheet(_ChatProfile profile) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ChatMediaSheet(
        threadName: profile.name,
        items: _mediaItems,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeProfile = _profiles[_selectedProfileIndex];
    final messages = _currentMessages;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Chat',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                      ),
                      Text(
                        '1-to-1 • Groups • QR Pairing',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton.filledTonal(
                        tooltip: 'Media Gallery',
                        onPressed: () => _openMediaGallerySheet(activeProfile),
                        icon: const Icon(Icons.perm_media_rounded),
                      ),
                      const SizedBox(width: 8),
                      ActionChip(
                        avatar: const Icon(Icons.qr_code_2_rounded, size: 18),
                        label: const Text('My QR'),
                        onPressed: _openQrPairingSheet,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 76,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _profiles.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final profile = _profiles[index];
                  final isSelected = index == _selectedProfileIndex;
                  return LiquidGlassCard(
                    useBlur: false,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    borderRadius: 20,
                    onTap: () => setState(() => _selectedProfileIndex = index),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: isSelected
                              ? scheme.primary
                              : scheme.secondaryContainer,
                          child: Text(
                            profile.name.isNotEmpty ? profile.name[0] : 'U',
                            style: TextStyle(
                              color: isSelected
                                  ? scheme.onPrimary
                                  : scheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.name,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              profile.handle,
                              style: TextStyle(
                                fontSize: 11,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _openContactDetailsSheet(profile),
                          child: Icon(
                            Icons.info_outline_rounded,
                            size: 16,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: messages.isEmpty
                  ? Center(
                      child: Text(
                        'No messages yet with ${activeProfile.name}.',
                        style: TextStyle(color: scheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.builder(
                      controller: _messagesScrollController,
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        return Align(
                          alignment: msg.isMe
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 300),
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: msg.isMe
                                  ? scheme.primary.withValues(alpha: 0.22)
                                  : scheme.surfaceContainerHighest
                                      .withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              crossAxisAlignment: msg.isMe
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                              children: [
                                Text(msg.text),
                                const SizedBox(height: 2),
                                Text(
                                  msg.time,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 112),
              child: LiquidGlassCard(
                useBlur: false,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                borderRadius: 28,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        textInputAction: TextInputAction.send,
                        decoration: InputDecoration(
                          hintText: 'Message ${activeProfile.name}...',
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    IconButton(
                      onPressed: _sendMessage,
                      icon: Icon(Icons.send_rounded, color: scheme.primary),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
