# Implementation Plan: Enhanced Professional Portfolio Website

**Branch**: `002-enhanced-portfolio-spec` | **Date**: 2026-04-14 | **Status**: Phase 1 Complete
**Spec**: `/specs/002-enhanced-portfolio-spec/spec.md`  
**Input**: Feature specification + clarifications from `/speckit.clarify`

---

## Summary

Build a high-performance, conversion-focused portfolio website showcasing 20+ production Flutter apps for **Serag Eldin Sabry** (Senior Flutter Developer). The site will establish professional credibility, enable SEO discovery, and drive 5+ qualified inquiries per month through a modern static site architecture with serverless contact form integration.

**Key Strategy**: Static-first website with serverless form backend, static JSON data layer, automated link verification, and progressive enhancement for maximum performance and discoverability.

---

## Technical Context

**Language/Version**: Dart 3.1+ (Flutter SDK latest stable)  
**Primary Dependencies**: 
- Framework: **Flutter web** (Material Design 3, performance-optimized)
- Form Backend: **Formspree** or **Netlify Forms** (fully serverless, zero infrastructure)
- Styling: **Flutter Material Design 3** (responsive design, theme system)
- Data Layer: **JSON files** (version-controlled in `lib/data/`)

**Storage**: 
- Projects: `lib/data/projects.json` (version-controlled)
- Skills: `lib/data/skills.json` (version-controlled)
- Experience: `lib/data/experience.json` (version-controlled)
- Static build output: `build/web/` (deployed to hosting platform)

**Testing**: 
- Unit: **Flutter test** (widget and utility testing)
- Integration: **Integration testing** (flutter_test framework)
- Link Checker: **broken_link_checker** Dart package (monthly CI/CD job)

**Target Platform**: 
- Web browsers (Chrome, Firefox, Safari, Edge latest 2 versions)
- Mobile browsers (iOS Safari 12+, Chrome Android latest)
- Static hosting: **Firebase Hosting**, **Vercel**, or **Netlify** (recommended)

**Project Type**: **Static Site / Web Portfolio** (JAMstack architecture)

**Performance Goals**: 
- Page load: < 3 seconds on 3G
- First Contentful Paint (FCP): < 1.5 seconds
- Largest Contentful Paint (LCP): < 2.5 seconds
- Lighthouse Performance Score: > 90
- Search/filter response: < 500ms (client-side filtering)

**Constraints**:
- Cumulative Layout Shift (CLS): < 0.1
- Total bundle size: < 100KB (gzipped)
- Time to Interactive (TTI): < 3.5 seconds
- Zero external JavaScript dependencies for critical rendering path (progressive enhancement)

**Scale/Scope**: 
- 20+ projects to display
- 12+ technical skills to showcase
- 4 experience entries
- 5 user personas to serve
- ~5-8 pages (home, portfolio, about, contact, etc.)
- Monthly link verification job
- No real-time features required

---

## Constitution Check

**Gate Status**: ✅ PASS (No violations detected)

This feature aligns with standard web development best practices:

- ✅ **Performance-First Architecture**: Static site generation prioritizes core web vitals
- ✅ **Maintainability**: Version-controlled data simplifies updates and rollbacks
- ✅ **Scalability**: Serverless form backend scales automatically; static content serves globally
- ✅ **Security**: No custom backend code reduces attack surface; form data sent via HTTPS to Formspree
- ✅ **Accessibility**: WCAG 2.1 Level AA compliance built into design system (Tailwind + semantic HTML)
- ✅ **SEO Compliance**: Server-side rendering (Next.js) ensures crawlability; structured data supported
- ✅ **Testing**: Unit + integration + link verification provides comprehensive coverage
- ✅ **DevOps**: CI/CD pipeline for automated testing, link checking, and deployment ready

**No Constitution violations identified**. Plan proceeds to Phase 0 research.

---

## Project Structure

### Documentation (this feature)

```text
specs/002-enhanced-portfolio-spec/
├── spec.md              # Feature specification (DONE)
├── checklists/
│   └── requirements.md  # Quality validation checklist (DONE)
├── plan.md              # This file - Implementation plan
├── research.md          # Phase 0 output (IN PROGRESS)
├── data-model.md        # Phase 1 output (IN PROGRESS)
├── quickstart.md        # Phase 1 output (IN PROGRESS)
├── contracts/           # Phase 1 output (IN PROGRESS)
│   ├── api.md           # Formspree API contract
│   ├── data-schema.md   # JSON data format contracts
│   └── ui-contract.md   # UI/component contracts
└── tasks.md             # Phase 2 output (TODO - /speckit.tasks)
```

### Source Code (repository root)

**Selected Structure**: Single Flutter web application with modular organization

```text
/
├── web/
│   ├── index.html              # Web entry point
│   ├── manifest.json           # Web app manifest
│   └── icons/                  # Web app icons
│
├── lib/
│   ├── main.dart               # App entry point
│   │
│   ├── screens/                # Full page screens
│   │   ├── home_screen.dart
│   │   ├── portfolio_screen.dart
│   │   ├── about_screen.dart
│   │   ├── skills_screen.dart
│   │   ├── contact_screen.dart
│   │   └── experience_screen.dart
│   │
│   ├── widgets/                # Reusable widgets/components
│   │   ├── navigation_bar.dart
│   │   ├── hero_section.dart
│   │   ├── project_card.dart
│   │   ├── skill_badge.dart
│   │   ├── skill_section.dart
│   │   ├── experience_timeline.dart
│   │   ├── contact_form.dart
│   │   ├── footer.dart
│   │   └── common/             # Shared utility widgets
│   │       ├── custom_button.dart
│   │       ├── custom_text_field.dart
│   │       └── responsive_layout.dart
│   │
│   ├── data/                   # Version-controlled data (JSON)
│   │   ├── projects.json
│   │   ├── skills.json
│   │   ├── experience.json
│   │   ├── achievements.json
│   │   └── profile.json
│   │
│   ├── models/                 # Dart data models
│   │   ├── project.dart
│   │   ├── skill.dart
│   │   ├── experience.dart
│   │   ├── achievement.dart
│   │   └── profile.dart
│   │
│   ├── services/               # Business logic and data handling
│   │   ├── data_loader.dart    # Load and parse JSON data
│   │   ├── analytics_service.dart # Google Analytics integration
│   │   ├── seo_service.dart    # SEO utilities (meta tags, schema)
│   │   ├── form_service.dart   # Formspree integration
│   │   ├── validators.dart     # Form and data validation
│   │   └── link_checker.dart   # Link verification service
│   │
│   ├── theme/                  # Theming and styling
│   │   ├── app_theme.dart
│   │   ├── colors.dart
│   │   └── text_styles.dart
│   │
│   └── utils/                  # Helper utilities
│       ├── constants.dart
│       ├── extensions.dart
│       └── logger.dart
│
├── test/                       # Test suites
│   ├── unit/                   # Unit tests
│   │   ├── models/
│   │   ├── services/
│   │   └── utils/
│   ├── widget/                 # Widget tests
│   │   ├── widgets/
│   │   └── screens/
│   └── integration/            # Integration tests
│       ├── form_submission_test.dart
│       ├── data_loading_test.dart
│       └── seo_rendering_test.dart
│
├── scripts/                    # Build and utility scripts
│   ├── verify_links.dart       # Monthly app store link verification
│   ├── generate_sitemap.dart
│   └── generate_schema.dart    # Generate JSON-LD schema
│
├── .github/
│   └── workflows/              # CI/CD pipeline
│       ├── test.yml            # Run tests on PR
│       ├── link-check.yml      # Monthly link verification
│       └── deploy.yml          # Deploy to Firebase/Vercel on main
│
├── pubspec.yaml                # Flutter dependencies and metadata
├── pubspec.lock                # Locked dependencies
├── analysis_options.yaml       # Dart analyzer configuration
└── README.md                   # Project documentation
```

**Structure Rationale**:
- Single Flutter app simplifies deployment and maintenance
- Data layer separated into JSON files (version-controlled, easy to update)
- Widgets organized by domain (Navigation, Hero, Portfolio, etc.)
- Models provide type-safe data representation with Dart
- Services handle business logic and external integrations
- Modular theme system for consistent styling across app
- Test structure mirrors source structure for easy discovery
- Scripts directory for automated tasks (link checking, schema generation)
- GitHub Actions for CI/CD (testing, link verification, deployment)

---

## Key Implementation Decisions

### 1. Flutter Web Framework

**Why Flutter web?**
- ✅ **Portfolio demonstrates expertise**: Building the portfolio in Flutter showcases proficiency with the primary technology
- ✅ **Code reusability**: Potential to share code/logic with the Flutter mobile portfolio (iOS/Android)
- ✅ **Performance-optimized**: Flutter web compiles to efficient JavaScript, excellent Core Web Vitals
- ✅ **Responsive design**: Built-in responsive widgets (Material Design 3) work seamlessly across devices
- ✅ **Developer experience**: Single language (Dart) throughout eliminates context switching
- ✅ **Professional presentation**: Demonstrates mastery of the framework for senior developer positioning
- ✅ **Hot reload development**: Faster iteration during development with hot reload feature

### 2. Data Layer: JSON Files (Not Database)

**Why JSON files?**
- ✅ Version-controlled alongside code (git history, rollback capability)
- ✅ No database infrastructure required (serverless-ready)
- ✅ Easy to update manually or via CI/CD
- ✅ Perfect for portfolio size (20+ projects)
- ✅ Can migrate to CMS/database in Phase 3 without architecture change
- ✅ Type-safe with TypeScript (runtime validation)

**File structure**:
```json
// lib/data/projects.json
[
  {
    "id": "fawtarra-pos",
    "name": "Fawtarra POS",
    "category": "POS",
    "description": "ZATCA-compliant restaurant POS system",
    "platforms": ["iOS", "Android"],
    "storeLinks": {
      "playStore": "https://play.google.com/store/apps/details?id=com.pos.fawttarra",
      "appStore": "https://apps.apple.com/sa/app/fawtarra-pos/id1234567890"
    },
    "launchDate": "2022-03-15",
    "skills": ["flutter", "dart", "payment-gateway", "pos-systems"],
    "status": "active"
  },
  // ... more projects
]
```

**Data loading in Dart**:
```dart
// lib/services/data_loader.dart
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/project.dart';

class DataLoader {
  static Future<List<Project>> loadProjects() async {
    final String jsonString = await rootBundle.loadString('lib/data/projects.json');
    final List<dynamic> jsonData = jsonDecode(jsonString);
    return jsonData.map((json) => Project.fromJson(json)).toList();
  }
}
```

### 3. Serverless Contact Form

**Why Formspree / Netlify Forms?**
- ✅ Zero backend infrastructure
- ✅ Fully managed (spam filtering, deliverability)
- ✅ GDPR/privacy-compliant default
- ✅ Automatic email notifications
- ✅ Can redirect to thank-you page
- ✅ No need to manage email service credentials
- ✅ Scales automatically (no rate limiting setup needed on our side)

**Integration approach**:
```html
<!-- Contact form in Next.js component -->
<form action="https://formspree.io/f/YOUR_FORM_ID" method="POST">
  <input type="email" name="email" required />
  <textarea name="message" required></textarea>
  <button type="submit">Send</button>
</form>
```

### 4. App Store Link Verification

**Monthly automated link checking**:

```bash
# CI/CD job (GitHub Actions) - runs 1st of each month
# .github/workflows/link-check.yml
name: Monthly Link Verification
on:
  schedule:
    - cron: '0 0 1 * *'  # 1st of every month at midnight UTC

jobs:
  check-links:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: 'latest'
      - run: dart pub get
      - run: dart run scripts/verify_links.dart
      - run: dart run scripts/report_links.dart
```

**Dart implementation**:
```dart
// lib/services/link_checker.dart
import 'package:http/http.dart' as http;

class LinkChecker {
  static Future<Map<String, bool>> verifyAppStoreLinks(List<String> urls) async {
    final results = <String, bool>{};
    
    for (final url in urls) {
      try {
        final response = await http.head(Uri.parse(url))
            .timeout(const Duration(seconds: 10));
        results[url] = response.statusCode == 200;
      } catch (e) {
        results[url] = false;
      }
    }
    
    return results;
  }
}
```

Script (`scripts/verify-links.js`):
- Loads all projects from `src/data/projects.json`
- Checks Play Store and App Store links (HTTP 200 response)
- Generates report: active/broken/removed
- Logs broken links for manual review
- Updates project status if needed

**Quarterly manual review**:
- Developer reviews link report
- Updates project status (active → archived/removed)
- Updates project data if links changed
- Commits changes to git

---

## Phase 0: Research Tasks (Resolve Unknowns)

### Research Item 1: Optimal Next.js Configuration for Portfolio Performance

**Task**: Determine specific Next.js optimization settings needed for < 3 sec load time

**Key Questions to Answer**:
- Image optimization settings (webp conversion, size breakpoints)
- Font loading strategy (system fonts vs. custom fonts)
- Code splitting boundaries and lazy loading strategy
- CDN and caching headers optimization
- Compression settings (gzip vs. brotli)

**Expected Output**: `research.md` section with recommended Next.js configuration

### Research Item 2: Formspree vs. Netlify Forms vs. Alternative Serverless Form Solutions

**Task**: Evaluate and recommend serverless form solutions for contact form handling

**Comparison Factors**:
- Ease of integration with Next.js
- Email delivery reliability (SPF, DKIM, bounce handling)
- Spam filtering capabilities
- Free tier vs. paid (project cost)
- GDPR/privacy compliance
- Custom redirect/thank-you page support
- Rate limiting options

**Expected Output**: `research.md` section recommending specific service + rationale

### Research Item 3: Playwright vs. Cypress for E2E Testing Link Verification

**Task**: Evaluate E2E testing framework for automated link verification and performance testing

**Comparison Factors**:
- CI/CD integration ease
- Browser support (especially headless Chrome)
- Performance metrics capture (Lighthouse integration)
- Reliability and flakiness
- API for custom link checking logic
- Community support and documentation

**Expected Output**: `research.md` section recommending testing framework

### Research Item 4: Google Analytics vs. Fathom Analytics for Privacy-First Tracking

**Task**: Select analytics platform for tracking portfolio engagement without compromising privacy

**Comparison Factors**:
- GDPR compliance (Fathom is GDPR-native)
- User privacy (cookie-less tracking)
- Cost at scale (portfolio unlikely to hit expensive plans)
- Dashboard features needed (visitor source, conversion tracking)
- Integration simplicity with Next.js
- Privacy impact on user trust

**Expected Output**: `research.md` section recommending analytics solution

### Research Item 5: SEO Best Practices for Static Portfolios

**Task**: Research and document SEO strategies specific to Next.js static portfolios

**Key Topics**:
- Structured data markup (JSON-LD for Person schema)
- Meta tags and Open Graph optimization
- Sitemap and robots.txt generation
- Internal linking strategy for skill-based discovery
- Mobile-first indexing expectations
- Core Web Vitals signals for ranking

**Expected Output**: `research.md` section with SEO implementation strategy

---

## Phase 1: Design & Contracts

### Phase 1.1: Data Model Definition

**Output**: `data-model.md`

**Entities to Define**:

#### Entity: Project
```typescript
interface Project {
  id: string;                    // Unique identifier (slug format)
  name: string;                  // Project name
  category: 'POS' | 'KDS' | 'CDS' | 'Retail' | 'HR' | 'Other';
  description: string;           // Brief description (max 150 chars)
  detailedDescription?: string;  // Full description (max 500 chars)
  features?: string[];           // Key features (max 5)
  thumbnail?: string;            // Path to project icon
  storeLinks: {
    playStore?: string;          // Google Play Store URL
    appStore?: string;           // Apple App Store URL
  };
  platforms: ('iOS' | 'Android')[];
  launchDate: string;            // ISO date (YYYY-MM-DD)
  skills: string[];              // References to skill IDs
  achievements?: string[];       // Notable achievements
  status: 'active' | 'archived' | 'removed';
  verified: boolean;             // Link verification status
  lastVerified?: string;         // ISO date of last verification
}
```

#### Entity: Skill
```typescript
interface Skill {
  id: string;                    // Unique identifier (slug format)
  name: string;                  // Skill name
  category: 'Language' | 'Framework' | 'Platform' | 'Integration' | 'Tool' | 'Specialization';
  proficiencyLevel: 'Foundational' | 'Intermediate' | 'Expert';
  yearsOfExperience: number;
  projectCount: number;          // Calculated: count of projects using this skill
  description?: string;
}
```

#### Entity: Experience
```typescript
interface Experience {
  id: string;
  company: string;
  jobTitle: string;
  startDate: string;             // ISO date
  endDate?: string;              // null if current
  location?: string;
  description: string;           // Role focus (50-150 chars)
  achievements?: string[];
  skills: string[];              // Skill IDs used in this role
  current: boolean;
  order: number;                 // Display order (1, 2, 3, 4...)
}
```

#### Entity: Profile
```typescript
interface Profile {
  name: string;
  title: string;
  headline: string;              // < 100 chars
  summary: string;               // 150-300 chars
  photo?: string;                // Path to profile image
  location: string;
  yearsExperience: number;
  contact: {
    email: string;
    phone: string;
    linkedin: string;            // LinkedIn profile URL
  };
}
```

#### Entity: Achievement
```typescript
interface Achievement {
  id: string;
  title: string;
  category: 'Stability' | 'Performance' | 'Launch' | 'Architecture' | 'Leadership';
  metric: string;                // e.g., "80% crash reduction"
  description: string;
  impactArea?: string;
  timeframe?: string;
  verified: boolean;
}
```

**Validation Rules**:
- Project IDs must be unique and URL-safe (slug format)
- Store links must start with https://
- Launch dates must be valid ISO format and not in future
- Skill IDs referenced in projects must exist in skills.json
- Status can only be: active, archived, removed
- Skills can only reference valid category enums

### Phase 1.2: Interface Contracts

**Output**: `/contracts/` directory with contract specifications

#### Contract 1: Data Schema Contract
**File**: `contracts/data-schema.md`

Defines JSON structure for all data files (projects.json, skills.json, experience.json, profile.json, achievements.json). Includes:
- Field types and required/optional status
- Validation rules
- Example data
- Version number for schema changes

#### Contract 2: Formspree Integration Contract
**File**: `contracts/formspree-api.md`

Defines how ContactForm component integrates with Formspree:
- Form submission payload structure
- Success/error response handling
- Rate limiting behavior (5 submissions per IP per 24 hours)
- Error recovery and fallback behavior
- Email notification format developer receives

#### Contract 3: UI Component Contract
**File**: `contracts/ui-components.md`

Defines component contracts for major UI elements:
- Props interface for each component
- Expected HTML output structure (accessibility compliance)
- Responsive behavior at breakpoints
- Accessibility requirements (ARIA labels, semantic HTML)
- Performance constraints (render time, bundle size contribution)

### Phase 1.3: Agent Context Update

**Task**: Run context update script to register implementation plan in agent memory

```bash
bash .specify/scripts/bash/update-agent-context.sh claude
```

This updates the agent context file (e.g., `srag-skill.md` if using the srag Flutter skill) with:
- Technology stack decisions (Next.js, Formspree, Tailwind, etc.)
- Architecture overview
- Key constraints and performance goals
- Project structure
- Phase timeline

---

## Phase 2: Task Breakdown (Deferred to `/speckit.tasks`)

This phase will be executed by running `/speckit.tasks`, which will:

1. **Parse the implementation plan** to identify concrete work items
2. **Break down into manageable tasks** with dependencies
3. **Estimate effort** for each task (T-shirt sizes: S/M/L/XL)
4. **Assign ownership** (who should work on each task)
5. **Create execution order** based on dependencies
6. **Generate tasks.md** with detailed task list, acceptance criteria, and estimated timeline

**Expected tasks** (illustrative):
- T1: Setup Next.js project and Tailwind CSS
- T2: Create data models and TypeScript types
- T3: Implement ProjectCard component
- T4: Build portfolio browsing and filtering
- T5: Implement contact form with Formspree
- T6: Setup SEO (meta tags, structured data)
- T7: Write unit tests for components
- T8: Setup Playwright E2E tests
- T9: Setup CI/CD pipeline (GitHub Actions)
- T10: Performance optimization and testing
- T11: Accessibility audit and fixes
- T12: Deployment setup (Vercel/Netlify)

---

## Deployment & Operations

### Hosting Platform
- **Primary**: Vercel (native Next.js optimization)
- **Alternative**: Netlify (similar features, slightly different DX)

**Why**: Both offer zero-config deployment for Next.js, automatic HTTPS, CDN caching, and free tiers sufficient for portfolio traffic.

### CI/CD Pipeline (GitHub Actions)

```yaml
Triggers:
  - On PR: Run tests, lint, build
  - On commit to main: Deploy to production
  - Monthly (1st of month): Link verification job
  - Weekly: Performance regression check
```

### Monitoring & Alerts

- **Uptime**: Uptimerobot or similar (free tier sufficient)
- **Performance**: Vercel Analytics or Web Vitals integration
- **Errors**: Sentry (free tier) for JavaScript errors
- **Link Status**: Monthly report from link-checker job

### Update Process

**Adding a new project**:
1. Add project entry to `src/data/projects.json`
2. Commit and push to git
3. CI/CD automatically tests and deploys to production (< 2 minutes)

**Updating existing project**:
1. Edit entry in `src/data/projects.json`
2. Run `npm run verify:links` to validate store links
3. Commit and push
4. Automatic deployment

**Manual app store link check**:
1. Monthly: `npm run verify:links` (automated)
2. Quarterly: Manual review of link report
3. Update status if app removed/archived

---

## Success Criteria Validation

| Criterion | How Measured | Implementation |
|-----------|--------------|-----------------|
| Page load < 3 sec on 3G | Lighthouse, WebPageTest | Next.js optimization, image compression, code splitting |
| Lighthouse > 90 | Google Lighthouse audit | Image optimization, font loading, Core Web Vitals tuning |
| All 20+ apps linked | Link verification script | Monthly automated check + quarterly manual audit |
| 90% skill discovery < 30s | User testing, analytics | Clear visual hierarchy, skill section prominence |
| Mobile responsive | Responsive testing, Playwright | Tailwind CSS mobile-first design, touch-friendly targets (44px) |
| WCAG AA compliance | axe accessibility audit | Semantic HTML, ARIA labels, color contrast checks |
| 5+ monthly inquiries | Contact form analytics | Lead generation optimization, clear CTAs |
| 95% uptime | Monitoring service | Reliable hosting (Vercel), CDN caching, error handling |

---

## Timeline Estimate

**Phase 0 (Research)**: 2-3 days
- Evaluate tools and best practices
- Document decisions and rationale
- Generate research.md

**Phase 1 (Design)**: 3-5 days  
- Define data models and validation
- Create contract specifications
- Update agent context

**Phase 2 (Task Breakdown)**: 1 day
- Run /speckit.tasks
- Create detailed task list with effort estimates

**Phase 3 (Implementation)**: 10-15 days
- MVP implementation (basic portfolio + contact form): 7-10 days
- Testing (unit + E2E): 2-3 days
- Optimization & performance tuning: 1-2 days
- Deployment & launch: 1 day

**Total Estimate**: 3-4 weeks for full MVP launch

---

## Risk Register & Mitigations

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|-----------|
| Formspree service outage | Low | Medium | Setup fallback email link; display error message with alternative contact methods |
| Broken app store links | Medium | Low | Automated monthly verification; set alerts for failures; quarterly manual review |
| Poor SEO performance | Low | High | Hire SEO consultant if needed; implement structured data; monitor rankings monthly |
| Performance regression | Low | Medium | Automated Lighthouse checks in CI/CD; performance budget enforcement |
| Data loss in JSON files | Low | High | Git history provides full audit trail; backup to cloud storage; never delete history |

---

## Next Steps

1. ✅ **Complete Phase 0 Research**
   - Research tasks listed above
   - Consolidate findings into `research.md`
   - Resolve any unknowns with recommended tools/approaches

2. 🔄 **Complete Phase 1 Design** (In Progress)
   - Finalize `data-model.md` with entity definitions
   - Create `/contracts/` directory with interface contracts
   - Run agent context update script
   - Generate `quickstart.md` with local dev setup

3. ⏳ **Run Phase 2 Task Breakdown**
   - Execute `/speckit.tasks` command
   - Generate `tasks.md` with detailed task list
   - Assign team members and create calendar

4. 🚀 **Begin Implementation**
   - Start with T1: Project setup
   - Follow task dependencies
   - Track progress against timeline

---

## Document Control

| Version | Date | Status | Next Phase |
|---------|------|--------|-----------|
| 1.0 | 2026-04-14 | Phase 0-1 In Progress | Phase 0 research completion |

---

**Status**: ✅ READY FOR PHASE 0 RESEARCH & PHASE 1 DESIGN EXECUTION

