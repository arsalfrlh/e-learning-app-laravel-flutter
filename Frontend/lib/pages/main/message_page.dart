import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:elearning/models/chat.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({required this.receiver, required this.sender, super.key});
  final User sender;
  final User receiver;

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final ApiService apiService = ApiService();
  List<Chat> messageList = [];
  bool isLoading = false;
  XFile? gambar;
  final Color primaryOrange = const Color(0xFFFF9800);

  @override
  void initState() {
    super.initState();
    fetchMessage();
  }

  Future<void> fetchMessage() async {
    setState(() {
      isLoading = true;
    });
    try {
      final list = await apiService.getAllMessage(widget.receiver.id);
      messageList = list;
    } catch (e) {
      // handle error (optional): print or show snackbar
      debugPrint('fetchMessage error: $e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void pilih()async{
    gambar = await ImagePicker().pickImage(source: ImageSource.gallery);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        centerTitle: false,
        elevation: 1,
        backgroundColor: primaryOrange,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            BackButton(color: Colors.white),
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: widget.receiver.profile != null
                  ? CachedNetworkImage(
                      imageUrl:
                          "http://10.0.2.2:8000/images/${widget.receiver.profile}",
                      fit: BoxFit.cover,
                      width: 46,
                      height: 46,
                      errorWidget: (context, url, error) =>
                          Icon(Icons.person, size: 46, color: Colors.white24),
                    )
                  : Icon(Icons.person, size: 46, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.receiver.name,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width - 220,
                  child: Text(
                    widget.receiver.bio ?? "Tidak ada bio",
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.9)),
                  ),
                )
              ],
            )
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.local_phone),
            onPressed: () {},
            color: Colors.white,
          ),
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {},
            color: Colors.white,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: fetchMessage,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                itemCount: messageList.length,
                // show messages from older to newer. If your API returns newest first,
                // you might want to reverse the list or change index access.
                itemBuilder: (context, index) {
                  final msg = messageList[index];
                  final isMe = msg.user.id == widget.sender.id;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment:
                          isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMe) ...[
                          // small avatar for left side
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: msg.user.profile != null
                                ? CachedNetworkImage(
                                    imageUrl:
                                        "http://10.0.2.2:8000/images/${msg.user.profile}",
                                    width: 36,
                                    height: 36,
                                    fit: BoxFit.cover,
                                    errorWidget: (c, u, e) =>
                                        Container(width: 36, height: 36, color: Colors.grey),
                                  )
                                : Container(
                                    width: 36,
                                    height: 36,
                                    color: Colors.grey.shade300,
                                    child: const Icon(Icons.person, size: 20),
                                  ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: _ChatBubble(
                            messages: msg,
                            isMe: isMe,
                            orange: primaryOrange,
                          ),
                        ),
                        if (isMe) const SizedBox(width: 44) // keep spacing for right side
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          ChatInputField(
            pilih: pilih,
            onSend: (String text) async{
              if(text.isNotEmpty){
                final response = await apiService.sendMessage(widget.receiver.id, text, gambar);
                if(response['success'] == true){
                  await fetchMessage();
                }else{
                  AwesomeDialog(
                    context: context,
                    dialogType: DialogType.error,
                    animType: AnimType.bottomSlide,
                    title: "Error",
                    desc: response['message'].toString(),
                    btnOkColor: Colors.red,
                    btnOkOnPress: (){}
                  ).show();
                }
              }
            },
            orange: primaryOrange,
          ),
        ],
      ),
    );
  }
}

class ChatInputField extends StatefulWidget {
  final void Function(String text)? onSend;
  final Color? orange;
  const ChatInputField({this.onSend, this.orange, super.key, required this.pilih});
  final VoidCallback pilih;

  @override
  State<ChatInputField> createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  bool _showAttachment = false;
  final TextEditingController _ctrl = TextEditingController();

  void _updateAttachmentState() {
    setState(() {
      _showAttachment = !_showAttachment;
    });
  }

  @override
  Widget build(BuildContext context) {
    final orange = widget.orange ?? const Color(0xFFFF9800);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -3),
            blurRadius: 12,
            color: Colors.black.withOpacity(0.03),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              onPressed: widget.pilih,
              icon: Icon(Icons.add_circle_outline),
              color: orange,
            ),
            Expanded(
              child: TextField(
                controller: _ctrl,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'Ketik pesan...',
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.attachment_outlined,
                            color: _showAttachment ? orange : Colors.grey),
                        onPressed: _updateAttachmentState,
                      ),
                      IconButton(
                        icon: const Icon(Icons.camera_alt_outlined),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                final text = _ctrl.text.trim();
                if (text.isNotEmpty) {
                  widget.onSend?.call(text);
                  _ctrl.clear();
                }
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: orange.withOpacity(0.25),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(Icons.send, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final Chat messages;
  final bool isMe;
  final Color orange;
  const _ChatBubble({
    required this.messages,
    required this.isMe,
    required this.orange,
  });

  @override
  Widget build(BuildContext context) {
    // max width so bubble doesn't stretch full screen
    final maxBubbleWidth = MediaQuery.of(context).size.width * 0.72;

    // background for bubble: orange filled for me, light orange translucent for others
    final backgroundColor = isMe ? orange : orange.withOpacity(0.08);
    final textColor = isMe ? Colors.white : Colors.black87;

    // We'll show gambar first (if present), then message text (if non-empty).
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxBubbleWidth),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (messages.gambar != null && messages.gambar!.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(
                  bottom: messages.message.isNotEmpty ? 8.0 : 0.0),
              child: Container(
                // image container with rounded corners + shadow (chosen option)
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: CachedNetworkImage(
                    imageUrl:
                        "http://10.0.2.2:8000/images/${messages.gambar}",
                    placeholder: (context, url) => AspectRatio(
                      aspectRatio: 4 / 3,
                      child: Container(
                        color: Colors.grey.shade200,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                    ),
                    errorWidget: (context, url, error) => AspectRatio(
                      aspectRatio: 4 / 3,
                      child: Container(
                        color: Colors.grey.shade200,
                        child: const Center(child: Icon(Icons.broken_image)),
                      ),
                    ),
                    fit: BoxFit.cover,
                    width: double.infinity,
                    // set height but let BoxFit cover manage crop
                    height: 200,
                  ),
                ),
              ),
            ),
          if (messages.message.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(isMe ? 18 : 6),
                  topRight: Radius.circular(isMe ? 6 : 18),
                  bottomLeft: const Radius.circular(18),
                  bottomRight: const Radius.circular(18),
                ),
              ),
              child: Text(
                messages.message,
                style: TextStyle(color: textColor, fontSize: 15),
              ),
            ),
          const SizedBox(height: 6),
          // small timestamp (optional)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _formatTime(messages.createAt),
                style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w400),
              ),
              const SizedBox(width: 6),
              if (isMe)
              messages.status == 'read'
                ? Icon(
                  Icons.done_all,
                  size: 14,
                  color: Colors.green,
                )
                : Icon(
                  Icons.done_all,
                  size: 14,
                  color: Colors.grey.shade500,
                )
            ],
          )
        ],
      ),
    );
  }

  static String _formatTime(DateTime dt) {
    try {
      // show only hour:minute, safe for nulls
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return "";
    }
  }
}