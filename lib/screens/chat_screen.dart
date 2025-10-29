import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'package:chat_file_flutter/models/contact.dart';
import 'package:chat_file_flutter/models/message.dart';
import 'package:chat_file_flutter/services/chat_service.dart';
import 'package:file_picker/file_picker.dart';

class ChatScreen extends StatefulWidget {
  final Contact contact;

  const ChatScreen({super.key, required this.contact});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<Message> _messages = [];

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  _loadMessages() async {
    final messages = await ChatService().getMessages(widget.contact.id);
    setState(() {
      _messages = messages;
    });
    _scrollToBottom();
  }

  _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  _sendMessage() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    final message = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: '1', // 当前用户ID
      receiverId: widget.contact.id,
      content: text,
      type: MessageType.text,
      timestamp: DateTime.now(),
      isSent: true,
    );

    setState(() {
      _messages.add(message);
    });

    _textController.clear();
    _scrollToBottom();

    // 发送消息到服务端
    await ChatService().sendMessage(message);
  }

  _pickAndSendFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      final filePath = result.files.single.path;
      if (filePath != null) {
        final message = await ChatService().sendFile(
          widget.contact.id,
          filePath,
        );
        setState(() {
          _messages.add(message);
        });
        _scrollToBottom();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.blue[100],
                  child: Text(
                    widget.contact.name.substring(0, 1),
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (widget.contact.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.contact.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  widget.contact.isOnline ? '在线' : '离线',
                  style: TextStyle(
                    fontSize: 12,
                    color: widget.contact.isOnline ? Colors.green : Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        actions: [
          IconButton(
            icon: Icon(Icons.phone),
            onPressed: () {
              // 通话功能
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('通话功能开发中')),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.videocam),
            onPressed: () {
              // 视频通话功能
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('视频通话功能开发中')),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {
              // 更多选项
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('更多选项开发中')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
              ),
              child: ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(vertical: 10),
                itemCount: _messages.length,
                itemBuilder: (context, index) {
                  final message = _messages[index];
                  return _buildMessageItem(message);
                },
              ),
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildMessageItem(Message message) {
    final isSent = message.isSent;
    final isFile = message.type == MessageType.file;

    if (isFile) {
      return _buildFileMessage(message, isSent);
    } else {
      return _buildTextMessage(message, isSent);
    }
  }

  Widget _buildTextMessage(Message message, bool isSent) {
    return Container(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSent ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          message.content,
          style: TextStyle(
            color: isSent ? Colors.white : Colors.black87,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildFileMessage(Message message, bool isSent) {
    // 使用平台无关的路径分隔符
    final fileName = message.content.split(Platform.pathSeparator).last;
    final fileExtension = fileName.split('.').last.toUpperCase();

    return Container(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: _getFileColor(fileExtension).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _getFileIcon(fileExtension),
                    size: 22,
                    color: _getFileColor(fileExtension),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fileName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        '$fileExtension 文件',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // 下载文件
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('文件下载功能开发中')),
                    );
                  },
                  icon: Icon(
                    Icons.download_rounded,
                    size: 18,
                  ),
                  label: Text('下载'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: () {
                    // 分享文件
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('文件分享功能开发中')),
                    );
                  },
                  icon: Icon(
                    Icons.share_rounded,
                    size: 18,
                  ),
                  label: Text('分享'),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getFileIcon(String extension) {
    switch (extension) {
      case 'PDF':
        return Icons.picture_as_pdf_rounded;
      case 'DOC':
      case 'DOCX':
        return Icons.description_rounded;
      case 'XLS':
      case 'XLSX':
        return Icons.table_chart_rounded;
      case 'PPT':
      case 'PPTX':
        return Icons.slideshow_rounded;
      case 'JPG':
      case 'JPEG':
      case 'PNG':
        return Icons.image_rounded;
      case 'MP3':
      case 'WAV':
        return Icons.audiotrack_rounded;
      case 'MP4':
      case 'AVI':
        return Icons.video_library_rounded;
      default:
        return Icons.insert_drive_file_rounded;
    }
  }

  Color _getFileColor(String extension) {
    switch (extension) {
      case 'PDF':
        return Colors.red;
      case 'DOC':
      case 'DOCX':
        return Colors.blue;
      case 'XLS':
      case 'XLSX':
        return Colors.green;
      case 'PPT':
      case 'PPTX':
        return Colors.orange;
      case 'JPG':
      case 'JPEG':
      case 'PNG':
        return Colors.purple;
      case 'MP3':
      case 'WAV':
        return Colors.pink;
      case 'MP4':
      case 'AVI':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }

  Widget _buildInputArea() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
        color: Colors.white,
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.attach_file_rounded),
            onPressed: _pickAndSendFile,
            color: Colors.grey[700],
          ),
          IconButton(
            icon: Icon(Icons.emoji_emotions_rounded),
            onPressed: () {
              // 表情选择
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('表情功能开发中')),
              );
            },
            color: Colors.grey[700],
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: _textController,
                decoration: InputDecoration(
                  hintText: '输入消息...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                ),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.only(left: 5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
            ),
            child: IconButton(
              icon: Icon(
                Icons.send_rounded,
                color: Colors.white,
              ),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}
