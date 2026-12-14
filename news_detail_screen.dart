import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config.dart';
import '../data/news.dart';
import '../data/repository.dart';
import '../theme.dart';
import '../widgets/news_card.dart';

/// Full story page: opened by tapping a headline or story text.
/// Shows the whole text (no cut-off) and scrolls.
class NewsDetailScreen extends StatefulWidget {
  final News news;
  const NewsDetailScreen({super.key, required this.news});
  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  late bool _saved = LocalPrefs.saved.contains(widget.news.id);
  News get n => widget.news;

  void _share() {
    final video = n.videoUrl.isNotEmpty ? '\n\n▶ ${n.videoUrl}' : '';
    Share.share('${n.title}\n\n${n.body}$video\n\n${AppConfig.shareFooter}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(n.categoryName),
        actions: [
          IconButton(
            icon: Icon(_saved ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => setState(() => _saved = LocalPrefs.toggleSaved(n.id)),
          ),
          IconButton(icon: const Icon(Icons.share), onPressed: _share),
        ],
      ),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Stack(fit: StackFit.expand, children: [
              NewsImage(news: n),
              if (n.videoUrl.isNotEmpty)
                Center(
                  child: IconButton.filled(
                    iconSize: 44,
                    style: IconButton.styleFrom(backgroundColor: Colors.black54),
                    icon: const Icon(Icons.play_arrow, color: Colors.white),
                    onPressed: () => launchUrl(Uri.parse(n.videoUrl),
                        mode: LaunchMode.externalApplication),
                  ),
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(n.title,
                  style: const TextStyle(
                      fontSize: 21, fontWeight: FontWeight.w800, height: 1.45, color: Brand.ink)),
              const SizedBox(height: 8),
              Text('${n.reporter} · ${n.district} · ${n.timeAgo}',
                  style: const TextStyle(fontSize: 12, color: Brand.muted)),
              const Divider(height: 28),
              SelectableText(n.body,
                  style: const TextStyle(fontSize: 17, height: 1.85, color: Color(0xFF222222))),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF25D366),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  onPressed: _share,
                  icon: const Icon(Icons.chat),
                  label: const Text('వాట్సాప్‌లో షేర్ చేయండి',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
