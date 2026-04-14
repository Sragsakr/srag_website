import 'dart:convert';

class SeoService {
  static final SeoService _instance = SeoService._internal();

  SeoService._internal();

  factory SeoService() {
    return _instance;
  }

  static const String baseUrl = 'https://srag-portfolio.dev';
  static const String title = 'Serag Eldin Sabry - Senior Flutter Developer | Portfolio';
  static const String description = 'Senior Flutter Developer with 5+ years experience. 20+ production apps, 50% performance improvement, 80% crash reduction. Specializing in high-performance mobile and POS systems.';
  static const String keywords = 'Flutter, Dart, Mobile App Developer, Senior Developer, POS Systems, Performance Optimization';

  Map<String, String> getMetaTags({
    String? pageTitle,
    String? pageDescription,
    String? pageUrl,
    String? imageUrl,
  }) {
    return {
      'title': pageTitle ?? title,
      'description': pageDescription ?? description,
      'keywords': keywords,
      'og:title': pageTitle ?? title,
      'og:description': pageDescription ?? description,
      'og:image': imageUrl ?? '$baseUrl/og-image.jpg',
      'og:type': 'website',
      'og:url': pageUrl ?? baseUrl,
      'twitter:card': 'summary_large_image',
      'twitter:title': pageTitle ?? title,
      'twitter:description': pageDescription ?? description,
      'twitter:image': imageUrl ?? '$baseUrl/og-image.jpg',
      'canonical': pageUrl ?? baseUrl,
      'viewport': 'width=device-width, initial-scale=1.0',
      'charset': 'UTF-8',
    };
  }

  String generatePersonSchema() {
    return jsonEncode({
      '@context': 'https://schema.org',
      '@type': 'Person',
      'name': 'Serag Eldin Sabry',
      'jobTitle': 'Senior Flutter Developer',
      'url': baseUrl,
      'email': 'srag.sabry@gmail.com',
      'telephone': '+201220045903',
      'sameAs': [
        'https://www.linkedin.com/in/serag-elin-sabry-sakr-6968351aa',
      ],
      'knowsAbout': ['Flutter', 'Dart', 'POS Systems', 'Mobile App Development'],
      'image': '$baseUrl/profile.jpg',
    });
  }

  String generateSoftwareApplicationSchema(Map<String, dynamic> project) {
    return jsonEncode({
      '@context': 'https://schema.org',
      '@type': 'SoftwareApplication',
      'name': project['name'],
      'description': project['description'],
      'url': project['url'] ?? baseUrl,
      'applicationCategory': 'BusinessApplication',
      'operatingSystem': (project['platforms'] as List).join(', '),
      'offers': {
        '@type': 'Offer',
        'price': '0',
        'priceCurrency': 'USD',
      },
    });
  }

  String generateBreadcrumbSchema(List<BreadcrumbItem> items) {
    final itemListElements = items.asMap().entries.map((entry) {
      return {
        '@type': 'ListItem',
        'position': entry.key + 1,
        'name': entry.value.name,
        'item': entry.value.url,
      };
    }).toList();

    return jsonEncode({
      '@context': 'https://schema.org',
      '@type': 'BreadcrumbList',
      'itemListElement': itemListElements,
    });
  }

  String generateSitemap(List<SitemapEntry> entries) {
    final buffer = StringBuffer();
    buffer.writeln('<?xml version="1.0" encoding="UTF-8"?>');
    buffer.writeln('<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">');

    for (final entry in entries) {
      buffer.writeln('<url>');
      buffer.writeln('<loc>${entry.url}</loc>');
      if (entry.lastModified != null) {
        buffer.writeln('<lastmod>${entry.lastModified}</lastmod>');
      }
      if (entry.priority != null) {
        buffer.writeln('<priority>${entry.priority}</priority>');
      }
      if (entry.changefreq != null) {
        buffer.writeln('<changefreq>${entry.changefreq}</changefreq>');
      }
      buffer.writeln('</url>');
    }

    buffer.writeln('</urlset>');
    return buffer.toString();
  }

  String generateRobotsTxt() {
    return '''User-agent: *
Allow: /
Disallow: /admin/
Disallow: /api/internal/

Sitemap: $baseUrl/sitemap.xml

User-agent: Googlebot
Allow: /

User-agent: Bingbot
Allow: /
''';
  }
}

class BreadcrumbItem {
  final String name;
  final String url;

  BreadcrumbItem({
    required this.name,
    required this.url,
  });
}

class SitemapEntry {
  final String url;
  final String? lastModified;
  final double? priority;
  final String? changefreq;

  SitemapEntry({
    required this.url,
    this.lastModified,
    this.priority,
    this.changefreq,
  });
}
