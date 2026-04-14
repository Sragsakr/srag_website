class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  // Google Analytics 4 Measurement ID - Replace with actual ID in production
  static const String gaId = 'G-XXXXXXXXXX';

  AnalyticsService._internal();

  factory AnalyticsService() {
    return _instance;
  }

  /// Initialize Google Analytics for web
  void initAnalytics() {
    // Initialize Google Analytics or similar service
    // This would integrate with google_analytics_flutter package
    // For now, this is a placeholder for phase implementation
    // In production: googleAnalytics.initialize(_gaId);
  }

  /// Track page views for all navigation events
  void trackPageView(String pageName, {String? pageTitle}) {
    // Track page views
    // Implementation would connect to Google Analytics or similar
    trackEvent('page_view', parameters: {
      'page_title': pageTitle ?? pageName,
      'page_location': 'https://srag-portfolio.dev/$pageName',
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track custom events with parameters
  void trackEvent(String eventName, {Map<String, dynamic>? parameters}) {
    // Track custom events
    // Implementation would connect to Google Analytics or similar
    // In production: googleAnalytics.logEvent(name: eventName, parameters: parameters);
  }

  /// Track form submission events
  void trackFormSubmission(String formName) {
    trackEvent('form_submission', parameters: {
      'form_name': formName,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track successful form submission (conversion)
  void trackFormSubmissionSuccess(String formName, {String? email}) {
    trackEvent('form_submission_success', parameters: {
      'form_name': formName,
      'email_domain': email?.split('@').last,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track form submission errors
  void trackFormSubmissionError(String formName, String errorMessage) {
    trackEvent('form_submission_error', parameters: {
      'form_name': formName,
      'error_message': errorMessage,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track project views and interactions
  void trackProjectView(String projectId, String projectName) {
    trackEvent('view_project', parameters: {
      'project_id': projectId,
      'project_name': projectName,
      'content_type': 'project',
    });
  }

  /// Track project link clicks (app store, external links)
  void trackProjectLinkClick(String projectName, String linkType, String url) {
    trackEvent('project_link_click', parameters: {
      'project_name': projectName,
      'link_type': linkType, // 'app_store', 'web_link', 'google_play', 'app_store_ios'
      'url': url,
    });
  }

  /// Track skill views
  void trackSkillView(String skillId, String skillName) {
    trackEvent('view_skill', parameters: {
      'skill_id': skillId,
      'skill_name': skillName,
      'content_type': 'skill',
    });
  }

  /// Track skill selection/filtering
  void trackSkillFilter(String searchQuery, int resultCount) {
    trackEvent('skill_filter', parameters: {
      'search_query': searchQuery,
      'result_count': resultCount,
    });
  }

  /// Track contact method interactions
  void trackContactClick(String contactMethod) {
    trackEvent('contact_click', parameters: {
      'contact_method': contactMethod, // 'email', 'phone', 'linkedin'
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track scroll depth for engagement metrics
  void trackScrollDepth(int scrollPercentage) {
    trackEvent('scroll_depth', parameters: {
      'percentage': scrollPercentage,
      'engaged_session_event': true,
    });
  }

  /// Track session duration
  void trackSessionDuration(Duration duration) {
    trackEvent('session_duration', parameters: {
      'duration_seconds': duration.inSeconds,
      'duration_minutes': duration.inMinutes,
    });
  }

  /// Track time on page
  void trackTimeOnPage(String pageName, Duration timeSpent) {
    trackEvent('time_on_page', parameters: {
      'page_name': pageName,
      'seconds': timeSpent.inSeconds,
    });
  }

  /// Track navigation events
  void trackNavigation(String fromPage, String toPage) {
    trackEvent('navigation', parameters: {
      'from_page': fromPage,
      'to_page': toPage,
    });
  }

  /// Track error events
  void trackError(String errorType, String errorMessage) {
    trackEvent('error', parameters: {
      'error_type': errorType,
      'error_message': errorMessage,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track user engagement
  void trackEngagement() {
    trackEvent('user_engagement', parameters: {
      'engagement_time_msec': 100,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track custom conversion goal
  void trackConversion(String conversionType, {Map<String, dynamic>? details}) {
    final parameters = details ?? {};
    parameters['conversion_type'] = conversionType;
    parameters['timestamp'] = DateTime.now().toIso8601String();
    trackEvent('conversion', parameters: parameters);
  }
}

