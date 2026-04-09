import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ContentBlockWidget extends StatelessWidget {
  final String content;
  final String? title;
  final bool isBold;
  final double? fontSize;

  const ContentBlockWidget({
    super.key, 
    required this.content, 
    this.title,
    this.isBold = false,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        content,
        style: TextStyle(
          fontSize: fontSize ?? 16,
          height: 1.6,
          color: AppTheme.textColor,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

class DefinitionBox extends StatelessWidget {
  final String content;
  final double? fontSize;

  const DefinitionBox({super.key, required this.content, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline_rounded, size: 18, color: AppTheme.primaryColor),
              const SizedBox(width: 8),
              const Text(
                'DEFINITION',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: fontSize ?? 15,
              fontWeight: FontWeight.w600,
              color: AppTheme.textColor,
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String text;
  final double? fontSize;

  const SectionHeading({super.key, required this.text, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 16),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize ?? 22,
          fontWeight: FontWeight.bold,
          color: AppTheme.textColor,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

class KeyPointsBox extends StatelessWidget {
  final String content;
  final String? title;
  final double? fontSize;

  const KeyPointsBox({super.key, required this.content, this.title, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_rounded, size: 20, color: Color(0xFF64748B)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title ?? 'Key Highlights',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: TextStyle(
              fontSize: fontSize ?? 15,
              color: const Color(0xFF475569),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class BulletList extends StatelessWidget {
  final String content;
  final double? fontSize;

  const BulletList({super.key, required this.content, this.fontSize});

  @override
  Widget build(BuildContext context) {
    final List<String> items = content.split('\n').where((s) => s.trim().isNotEmpty).toList();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Icon(Icons.circle, size: 6, color: AppTheme.primaryColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.replaceFirst(RegExp(r'^[*\-•]\s*'), '').trim(),
                    style: TextStyle(
                      fontSize: fontSize ?? 16,
                      height: 1.5,
                      color: AppTheme.textColor,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class ExampleBox extends StatelessWidget {
  final String content;
  final String? title;
  final double? fontSize;

  const ExampleBox({super.key, required this.content, this.title, this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.amber.withOpacity(0.05),
            Colors.orange.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded, size: 18, color: Colors.amber[800]),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title ?? 'Pro Tip',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber[800],
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: fontSize ?? 15,
              color: AppTheme.textColor,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class ImageBlock extends StatelessWidget {
  final String path;
  final String? caption;

  const ImageBlock({super.key, required this.path, this.caption});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              path,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  width: double.infinity,
                  color: Colors.grey[100],
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_not_supported_rounded, color: Colors.grey[400], size: 40),
                      const SizedBox(height: 12),
                      Text(
                        'Image not found: $path',
                        style: TextStyle(color: Colors.grey[500], fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          if (caption != null)
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 4),
              child: Text(
                caption!,
                style: TextStyle(
                  fontSize: 13,
                  color: AppTheme.subtitleColor.withOpacity(0.8),
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ContentTable extends StatelessWidget {
  final String content;
  final double? fontSize;

  const ContentTable({super.key, required this.content, this.fontSize});

  @override
  Widget build(BuildContext context) {
    final List<String> lines = content.split('\n').where((s) => s.trim().isNotEmpty).toList();
    if (lines.isEmpty) return const SizedBox.shrink();

    // Parse header
    final List<String> headerRow = lines[0]
        .split('|')
        .where((s) => s.trim().isNotEmpty)
        .map((s) => s.trim())
        .toList();

    // Parse rows, skipping header and separator line if it exists
    final List<List<String>> rows = [];
    for (int i = 1; i < lines.length; i++) {
      if (lines[i].contains('---') || !lines[i].contains('|')) continue;
      
      final List<String> row = lines[i]
          .split('|')
          .where((s) => s.trim().isNotEmpty)
          .map((s) => s.trim())
          .toList();
      if (row.length == headerRow.length) {
        rows.add(row);
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(AppTheme.primaryColor.withOpacity(0.05)),
          columns: headerRow.map((h) => DataColumn(
            label: Text(
              h,
              style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textColor),
            ),
          )).toList(),
          rows: rows.map((r) => DataRow(
            cells: r.map((cell) => DataCell(
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text(cell, style: TextStyle(
                  fontSize: fontSize ?? 14,
                  color: AppTheme.textColor,
                )),
              ),
            )).toList(),
          )).toList(),
        ),
      ),
    );
  }
}
