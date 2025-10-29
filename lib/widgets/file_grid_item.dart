import 'package:flutter/material.dart';

class FileGridItem extends StatelessWidget {
  final Map<String, dynamic> file;
  final VoidCallback onTap;

  const FileGridItem({super.key, required this.file, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getFileIcon(file['type']),
                  size: 30,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 10),
              Text(
                file['name'],
                style: TextStyle(fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 5),
              Text(
                file['size'],
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              SizedBox(height: 5),
              Text(
                file['date'],
                style: TextStyle(color: Colors.grey, fontSize: 12),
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
        return Icons.picture_as_pdf;
      case 'DOC':
      case 'DOCX':
        return Icons.description;
      case 'XLS':
      case 'XLSX':
        return Icons.table_chart;
      case 'PPT':
      case 'PPTX':
        return Icons.slideshow;
      case 'JPG':
      case 'JPEG':
      case 'PNG':
        return Icons.image;
      case 'MP3':
      case 'WAV':
        return Icons.audiotrack;
      case 'MP4':
      case 'AVI':
        return Icons.video_library;
      default:
        return Icons.insert_drive_file;
    }
  }
}
