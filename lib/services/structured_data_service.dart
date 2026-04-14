import 'dart:convert';
import '../models/profile.dart';
import '../models/project.dart';

class StructuredDataService {
  static const String baseUrl = 'https://srag-portfolio.dev';

  StructuredDataService._();

  static String generatePersonSchema(Profile profile) {
    final schema = {
      '@context': 'https://schema.org',
      '@type': 'Person',
      '@id': baseUrl,
      'name': profile.name,
      'jobTitle': profile.title,
      'url': baseUrl,
      'email': profile.email,
      'telephone': profile.phone,
      'location': {
        '@type': 'Place',
        'name': profile.location,
      },
      'image': '$baseUrl${profile.profileImage}',
      'description': profile.bio,
      'sameAs': [
        if (profile.links.linkedin != null) profile.links.linkedin,
        if (profile.links.github != null) profile.links.github,
        if (profile.links.twitter != null) profile.links.twitter,
      ],
      'knowsAbout': [
        'Flutter',
        'Dart',
        'Mobile Application Development',
        'Web Development',
        'POS Systems',
        'Performance Optimization',
        'Software Architecture',
      ],
    };

    return jsonEncode(schema);
  }

  static String generateOrganizationSchema(Profile profile) {
    final schema = {
      '@context': 'https://schema.org',
      '@type': 'ProfessionalService',
      '@id': baseUrl,
      'name': profile.name,
      'url': baseUrl,
      'logo': '$baseUrl/logo.png',
      'description': profile.bio,
      'founder': {
        '@type': 'Person',
        'name': profile.name,
      },
      'contactPoint': {
        '@type': 'ContactPoint',
        'telephone': profile.phone,
        'contactType': 'Customer Service',
        'email': profile.email,
      },
      'sameAs': [
        if (profile.links.linkedin != null) profile.links.linkedin,
        if (profile.links.github != null) profile.links.github,
        if (profile.links.twitter != null) profile.links.twitter,
      ],
    };

    return jsonEncode(schema);
  }

  static String generateSoftwareApplicationSchema(Project project) {
    final offers = <Map<String, dynamic>>[];

    if (project.storeLinks.playStore != null) {
      offers.add({
        '@type': 'Offer',
        'price': '0',
        'priceCurrency': 'USD',
        'url': project.storeLinks.playStore,
      });
    }

    if (project.storeLinks.appStore != null) {
      offers.add({
        '@type': 'Offer',
        'price': '0',
        'priceCurrency': 'USD',
        'url': project.storeLinks.appStore,
      });
    }

    final schema = {
      '@context': 'https://schema.org',
      '@type': 'SoftwareApplication',
      '@id': '$baseUrl#${_slugify(project.name)}',
      'name': project.name,
      'description': project.description,
      'url': baseUrl,
      'applicationCategory': 'BusinessApplication',
      'operatingSystem': project.platforms.join(', '),
      'datePublished': project.launchDate.toIso8601String().split('T')[0],
      'creator': {
        '@type': 'Person',
        'name': 'Serag Eldin Sabry',
        'url': baseUrl,
      },
      if (offers.isNotEmpty) 'offers': offers,
      'aggregateRating': {
        '@type': 'AggregateRating',
        'ratingValue': '5',
        'ratingCount': '1',
      },
    };

    return jsonEncode(schema);
  }

  static String generateBreadcrumbSchema(List<BreadcrumbItem> items) {
    final itemListElements = items.asMap().entries.map((entry) {
      return {
        '@type': 'ListItem',
        'position': entry.key + 1,
        'name': entry.value.name,
        'item': entry.value.url,
      };
    }).toList();

    final schema = {
      '@context': 'https://schema.org',
      '@type': 'BreadcrumbList',
      '@id': '$baseUrl#breadcrumb',
      'itemListElement': itemListElements,
    };

    return jsonEncode(schema);
  }

  static String generateWebSiteSchema() {
    final schema = {
      '@context': 'https://schema.org',
      '@type': 'WebSite',
      '@id': baseUrl,
      'url': baseUrl,
      'name': 'Serag Eldin Sabry - Portfolio',
      'description': 'Senior Flutter Developer Portfolio - 20+ production applications',
      'potentialAction': {
        '@type': 'SearchAction',
        'target': {
          '@type': 'EntryPoint',
          'urlTemplate': '$baseUrl/search?q={search_term_string}',
        },
        'query-input': 'required name=search_term_string',
      },
    };

    return jsonEncode(schema);
  }

  static String _slugify(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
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
