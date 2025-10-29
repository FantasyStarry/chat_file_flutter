import 'dart:io';
import 'package:chat_file_flutter/models/message.dart';
import 'package:chat_file_flutter/models/contact.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class ChatService {
  static final ChatService _instance = ChatService._internal();
  factory ChatService() => _instance;
  ChatService._internal();

  // 模拟聊天列表
  List<Contact> contacts = [
    Contact(
      id: '1',
      name: '张三',
      isOnline: true,
      lastMessage: '已发送文件：project_plan.pdf',
      lastMessageTime: DateTime.now().subtract(Duration(minutes: 5)),
    ),
    Contact(
      id: '2',
      name: '李四',
      isOnline: true,
      lastMessage: '图片',
      lastMessageTime: DateTime.now().subtract(Duration(minutes: 15)),
    ),
    Contact(
      id: '3',
      name: '王五',
      isOnline: false,
      lastMessage: '收到文件：report.docx',
      lastMessageTime: DateTime.now().subtract(Duration(hours: 1)),
    ),
    Contact(
      id: '4',
      name: '赵六',
      isOnline: true,
      lastMessage: '在线',
      lastMessageTime: DateTime.now().subtract(Duration(minutes: 30)),
    ),
    Contact(
      id: '5',
      name: '团队群聊',
      isOnline: true,
      lastMessage: '张三: 今天开会...',
      lastMessageTime: DateTime.now().subtract(Duration(minutes: 2)),
    ),
  ];

  // 模拟消息列表
  Map<String, List<Message>> chatMessages = {
    '1': [
      Message(
        id: '1',
        senderId: '2',
        receiverId: '1',
        content: '你好，需要把项目计划发给你吗？',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(Duration(minutes: 10)),
        isSent: false,
      ),
      Message(
        id: '2',
        senderId: '1',
        receiverId: '2',
        content: '好的，请发送给我，谢谢！',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(Duration(minutes: 9)),
        isSent: true,
      ),
      Message(
        id: '3',
        senderId: '2',
        receiverId: '1',
        content: '这是project_plan.pdf，包含详细的项目时间安排。',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(Duration(minutes: 8)),
        isSent: false,
      ),
      Message(
        id: '4',
        senderId: '2',
        receiverId: '1',
        content: 'file://project_plan.pdf',
        type: MessageType.file,
        timestamp: DateTime.now().subtract(Duration(minutes: 8)),
        isSent: false,
      ),
      Message(
        id: '5',
        senderId: '1',
        receiverId: '2',
        content: '已收到，我会仔细查看的。',
        type: MessageType.text,
        timestamp: DateTime.now().subtract(Duration(minutes: 5)),
        isSent: true,
      ),
    ],
  };

  // 获取联系人列表
  Future<List<Contact>> getContacts() async {
    await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
    return contacts;
  }

  // 获取聊天消息
  Future<List<Message>> getMessages(String contactId) async {
    await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
    return chatMessages[contactId] ?? [];
  }

  // 发送消息
  Future<void> sendMessage(Message message) async {
    await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
    
    if (!chatMessages.containsKey(message.receiverId)) {
      chatMessages[message.receiverId] = [];
    }
    chatMessages[message.receiverId]!.add(message);
    
    // 也要添加到发送方的聊天记录中
    if (!chatMessages.containsKey(message.senderId)) {
      chatMessages[message.senderId] = [];
    }
    chatMessages[message.senderId]!.add(message);
  }

  // 发送文件
  Future<Message> sendFile(String contactId, String filePath) async {
    File file = File(filePath);
    // 使用平台无关的路径分隔符
    String fileName = file.path.split(Platform.pathSeparator).last;
    
    Message fileMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: '1', // 当前用户ID
      receiverId: contactId,
      content: filePath,
      type: MessageType.file,
      timestamp: DateTime.now(),
      isSent: true,
    );

    await sendMessage(fileMessage);
    return fileMessage;
  }

  // 下载文件
  Future<void> downloadFile(String fileUrl, String fileName) async {
    try {
      var response = await Dio().get(
        fileUrl,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
        ),
      );
      
      // 保存文件到本地 - 使用跨平台的下载目录
      Directory? downloadDir;
      
      if (Platform.isWindows) {
        // Windows平台使用文档目录
        downloadDir = await getApplicationDocumentsDirectory();
      } else if (Platform.isAndroid || Platform.isIOS) {
        // 移动平台使用下载目录
        downloadDir = await getDownloadsDirectory();
      } else {
        // 其他平台也使用文档目录
        downloadDir = await getApplicationDocumentsDirectory();
      }
      
      // 如果获取不到特定的下载目录，则使用文档目录
      downloadDir ??= await getApplicationDocumentsDirectory();
      
      File file = File('${downloadDir.path}${Platform.pathSeparator}$fileName');
      await file.writeAsBytes(response.data);
    } catch (e) {
      print('下载文件失败: $e');
      rethrow;
    }
  }
}