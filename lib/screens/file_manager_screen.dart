import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class FileManagerScreen extends StatefulWidget {
  const FileManagerScreen({super.key});

  @override
  _FileManagerScreenState createState() => _FileManagerScreenState();
}

class _FileManagerScreenState extends State<FileManagerScreen> {
  // 模拟文件列表
  List<Map<String, dynamic>> files = [
    {
      'name': 'project_plan.pdf',
      'size': '2.4 MB',
      'type': 'PDF',
      'date': '2025-10-25',
    },
    {
      'name': 'Q3_report.docx',
      'size': '1.8 MB',
      'type': 'DOC',
      'date': '2025-10-20',
    },
    {
      'name': 'screenshot.png',
      'size': '1.2 MB',
      'type': 'PNG',
      'date': '2025-10-18',
    },
    {
      'name': 'audio_recording.mp3',
      'size': '5.6 MB',
      'type': 'MP3',
      'date': '2025-10-15',
    },
    {
      'name': 'demo_video.mp4',
      'size': '24.3 MB',
      'type': 'MP4',
      'date': '2025-10-10',
    },
    {
      'name': 'notes.txt',
      'size': '0.1 MB',
      'type': 'TXT',
      'date': '2025-10-05',
    },
  ];

  _pickAndUploadFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      final fileName = result.files.single.name;
      // 这里应该上传文件到服务器
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('文件 $fileName 已选择，实际应用中将上传到服务器'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
      
      // 添加新文件到列表顶部
      setState(() {
        files.insert(
          0,
          {
            'name': fileName,
            'size': '0 MB', // 实际应用中应该获取真实文件大小
            'type': fileName.split('.').last.toUpperCase(),
            'date': DateTime.now().toString().split(' ')[0],
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '我的文件',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // 搜索功能
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '全部文件 (${files.length})',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _pickAndUploadFile,
                  icon: Icon(Icons.upload_rounded),
                  label: Text('上传'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                // 实际应用中这里应该重新加载文件列表
                setState(() {});
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: files.length,
                  itemBuilder: (context, index) {
                    final file = files[index];
                    return _buildFileCard(file);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileCard(Map<String, dynamic> file) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          // 文件点击事件
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('打开文件: ${file['name']}'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 60,
                decoration: BoxDecoration(
                  color: _getFileColor(file['type']).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getFileIcon(file['type']),
                  size: 30,
                  color: _getFileColor(file['type']),
                ),
              ),
              SizedBox(height: 12),
              Text(
                file['name'],
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    file['size'],
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    file['date'],
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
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
}
