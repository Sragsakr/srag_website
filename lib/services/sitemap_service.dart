import 'package:intl/intl.dart';
import '../models/project.dart';

class SitemapService {
  static const String baseUrl = 'https://srag-portfolio.dev';

  SitemapService._();

  static String generateSitemap(List<Project> projects) {
    final buffer = StringBuffer();
    final dateFormat = DateFormat('yyyy-MM-dd');
    final today = dateFormat.format(DateTime.now());

    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln('<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"');
    buffer.writeln('         xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">');

    // Home page (highest priority)
    _addUrl(
      buffer,
      url: baseUrl,
      lastModified: today,
      changefreq: 'weekly',
      priority: 1.0,
    );

    // Main pages
    _addUrl(
      buffer,
      url: '$baseUrl/portfolio',
      lastModified: today,
      changefreq: 'weekly',
      priority: 0.9,
    );

    _addUrl(
      buffer,
      url: '$baseUrl/skills',
      lastModified: today,
      changefreq: 'monthly',
      priority: 0.8,
    );

    _addUrl(
      buffer,
      url: '$baseUrl/contact',
      lastModified: today,
      changefreq: 'yearly',
      priority: 0.7,
    );

    // Project pages (if project detail pages exist)
    for (final project in projects) {
      final projectUrl = '$baseUrl/portfolio/${_slugify(project.name)}';
      _addUrl(
        buffer,
        url: projectUrl,
        lastModified: dateFormat.format(project.launchDate),
        changefreq: 'monthly',
        priority: 0.8,
      );
    }

    buffer.writeln('</urlset>');
    return buffer.toString();
  }

  static void _addUrl(
    StringBuffer buffer, {
    required String url,
    required String lastModified,
    required String changefreq,
    required double priority,
  }) {
    buffer.writeln('  <url>');
    buffer.writeln('    <loc>$url</loc>');
    buffer.writeln('    <lastmod>$lastModified</lastmod>');
    buffer.writeln('    <changefreq>$changefreq</changefreq>');
    buffer.writeln('    <priority>$priority</priority>');
    buffer.writeln('  </url>');
  }

  static String _slugify(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
  }
}
