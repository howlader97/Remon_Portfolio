import 'package:flutter/material.dart';
import 'package:flutter_riverpod_template/portfolio/models/portfolio_models.dart';

class PortfolioData {
  PortfolioData._();

  // Personal Info
  static const String name = "Remon Chandra Howlader";
  static const String initials = "RH";
  static const String roleTitle = "Software Engineer (Flutter & Mobile Architecture)";
  static const String email = "remonhowlader97@gmail.com";
  static const String secondaryEmail = "chremon84@gmail.com";
  static const String phone = "+8801722877869";
  static const String location = "Dhaka, Bangladesh";
  static const String githubUrl = "https://github.com/howlader97";
  static const String linkedinUrl = "https://www.linkedin.com/in/chremon1";
  static const String facebookUrl = "https://www.facebook.com/ch.remon.1";
  static const String whatsappUrl = "https://wa.me/8801722877869";
  static const String resumeUrl = "https://drive.google.com/file/d/view?usp=sharing";

  static const String professionalSummary =
      "Senior Flutter & Mobile Application Developer with extensive experience in designing, "
      "developing, and maintaining scalable, high-performance cross-platform applications for Android "
      "and iOS. Strong expertise in Flutter, Dart, Clean Architecture, MVVM, and state management solutions "
      "including Riverpod, BLoC, and GetX. Proficient in RESTful API integration, Firebase, third-party SDKs, "
      "payment gateway integration, and real-time application development. Skilled in performance optimization, "
      "responsive UI development, CI/CD pipelines, and app deployment. Committed to writing clean, maintainable, "
      "and scalable code while delivering smooth, reliable, and user-friendly mobile experiences.";

  // Quick Stats
  static const List<Map<String, String>> stats = [
    {"label": "Years Exp.", "value": "3+"},
    {"label": "Published Apps", "value": "5+"},
    {"label": "Rendering Fluidity", "value": "60 FPS"},
    {"label": "Clean Architecture", "value": "100%"},
  ];

  // Professional Experience
  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      role: "Senior Flutter Developer",
      company: "MAK Tech Solution",
      period: "01/2025 – Present",
      location: "Dhaka, Bangladesh",
      highlights: [
        "Architect enterprise-grade mobile systems using Clean Architecture, Riverpod, and Bloc; built reusable widget libraries cutting feature delivery time by 30%.",
        "Engineered ultra-low latency real-time streaming modules using LiveKit, WebSockets, and WebRTC with automated fault-tolerant reconnection logic.",
        "Conducted comprehensive code reviews, profiled app memory/battery metrics using Flutter DevTools, and maintained automated GitHub Actions CI/CD pipelines.",
        "Integrated secure multi-channel auth, Stripe/SSLCommerz gateways, and Firebase suite (Auth, Firestore, FCM, Crashlytics) for continuous release monitoring.",
      ],
      techStack: [
        "Flutter",
        "Dart",
        "Riverpod",
        "Bloc",
        "Clean Architecture",
        "LiveKit",
        "WebRTC",
        "WebSockets",
        "Stripe",
        "SSLCommerz",
        "CI/CD",
        "Firebase",
      ],
    ),
    ExperienceItem(
      role: "Flutter Developer (Remote)",
      company: "Remote Client Projects",
      period: "2023 – 2024",
      location: "Remote",
      highlights: [
        "Collaborated remotely with international clients, translating complex Figma and Adobe XD design prototypes into pixel-perfect, responsive Flutter applications.",
        "Engineered modular, reusable UI design systems, custom animations, and responsive layouts delivering fluid 60 FPS performance across iOS and Android devices.",
        "Integrated RESTful APIs, managed asynchronous client-server communication, local persistence, and state management using Riverpod and GetX.",
        "Worked in asynchronous remote Agile environments, conducting Git-based code reviews and delivering sprint milestones with high code maintainability.",
      ],
      techStack: [
        "Flutter",
        "Dart",
        "Figma to Flutter",
        "UI/UX Design",
        "Responsive Layouts",
        "Custom Animations",
        "REST APIs",
        "Riverpod",
        "GetX",
        "Git",
      ],
    ),
  ];

  // Top Published Applications (Live on Stores)
  static const List<ProjectItem> publishedProjects = [
    ProjectItem(
      title: "Sonographer Pal",
      subtitle: "Medical Learning Application",
      platform: "Google Play Store",
      platformIcon: Icons.android_rounded,
      badgeColor: Color(0xFF10B981),
      storeUrl: "https://play.google.com/store/apps/details?id=com.shomoshotime.app&hl=en",
      storeButtonText: "Google Play",
      description:
          "Sonographer Pal is a production-ready Flutter application designed for sonography students, "
          "educators, and healthcare professionals. The app provides an accessible learning platform with "
          "educational resources, helping users improve their knowledge and practical understanding of medical sonography.",
      keyFeatures: [
        "Educational platform tailored for sonography learning and professional development.",
        "Secure user authentication and profile management.",
        "REST API integration for dynamic content and data synchronization.",
        "Responsive and intuitive UI optimized for a seamless learning experience.",
        "Performance-focused architecture for scalability and maintainability.",
        "Published on the Google Play Store with ongoing maintenance, feature enhancements, and bug fixes.",
      ],
      responsibilities: [
        "Developed and maintained the complete Flutter application.",
        "Designed and implemented responsive, user-friendly interfaces.",
        "Integrated REST APIs to deliver dynamic educational content.",
        "Implemented secure authentication and application state management using GetX.",
        "Optimized application performance and resolved production issues.",
        "Published the app on the Google Play Store and continued supporting it with regular updates, feature improvements, and bug fixes.",
      ],
      techStack: ["Flutter", "Dart", "GetX", "REST API", "HTTP", "Firebase", "Git & GitHub"],
    ),
    ProjectItem(
      title: "Inara Yoga",
      subtitle: "Studio Booking App",
      platform: "iOS & Android",
      platformIcon: Icons.devices_rounded,
      badgeColor: Color(0xFF38BDF8),
      storeUrl: "https://apps.apple.com/app/inara-yoga/id6759218108",
      storeButtonText: "App Store",
      secondaryStoreUrl: "https://play.google.com/store/apps/details?id=com.inara.georgeapp",
      secondaryStoreButtonText: "Google Play",
      secondaryPlatformIcon: Icons.android_rounded,
      description:
          "A premium iOS & Android studio booking application engineered for high-performance class scheduling, "
          "real-time spot reservations, and recurring memberships.",
      keyFeatures: [
        "Engineered real-time class booking engine with live spot counters and dynamic timetable filtering.",
        "Instant push notification confirmations and class reminders via Firebase Cloud Messaging (FCM).",
        "Integrated Apple In-App Purchases (StoreKit) & Google Play Billing for recurring subscriptions and digital session passes.",
        "Automated session balance calculations and wallet pass synchronization.",
        "Profiled rendering pipelines using Xcode Instruments to eradicate frame drops, delivering smooth 60 FPS transitions across all iOS & Android devices.",
      ],
      responsibilities: [
        "Architected end-to-end cross-platform application architecture using Clean Architecture principles.",
        "Implemented Apple StoreKit & Google Play In-App Purchases and recurring subscription lifecycle management.",
        "Optimized rendering performance to maintain constant 60 FPS with zero memory leaks.",
        "Published and deployed the application to Apple App Store Connect and Google Play Console.",
      ],
      techStack: ["Flutter", "Dart", "REST APIs", "StoreKit (IAP)", "Google Play", "Firebase FCM", "Xcode Instruments"],
      screenshots: [
        "assets/images/projects/inara_1.jpg",
        "assets/images/projects/inara_2.jpg",
        "assets/images/projects/inara_3.jpg",
      ],
    ),
    ProjectItem(
      title: "Nexprime",
      subtitle: "Multi-Vendor E-Commerce App",
      platform: "iOS App Store",
      platformIcon: Icons.apple,
      badgeColor: Color(0xFF00D2FF),
      storeUrl: "https://apps.apple.com/us/app/nexprime/id6764856489",
      storeButtonText: "App Store",
      description:
          "A feature-rich multi-vendor e-commerce mobile application where both vendors and customers "
          "can buy and sell products through a unified platform. The application provides a seamless shopping "
          "experience with secure payments, real-time communication, and live product showcasing.",
      keyFeatures: [
        "Multi-role system with Customer and Vendor accounts.",
        "Customers can browse, purchase, and also become sellers by listing their own products.",
        "Vendors can manage their stores, upload products, and host live streaming sessions to showcase products in real time.",
        "Built-in real-time messaging system for direct communication between customers and vendors.",
        "Secure online payments powered by Stripe Payment Gateway.",
        "Product browsing with categories, search, and detailed product information.",
        "Shopping cart, wishlist, and order management.",
        "User authentication and profile management.",
        "Responsive and user-friendly UI designed for a smooth shopping experience.",
      ],
      responsibilities: [
        "Architected multi-vendor e-commerce application using Riverpod for robust scalable state management.",
        "Integrated LiveKit real-time interactive video streaming for live vendor product showcases.",
        "Built real-time messaging channel for direct vendor-customer communication.",
        "Implemented secure Stripe payment gateway for seamless online checkout transactions.",
        "Engineered responsive and intuitive UI optimized across all device form factors.",
      ],
      techStack: ["Flutter", "Riverpod", "LiveKit", "Stripe", "REST API", "Git & GitHub"],
      screenshots: [
        "assets/images/projects/nexprime_1.png",
        "assets/images/projects/nexprime_2.jpg",
        "assets/images/projects/nexprime_3.jpg",
        "assets/images/projects/nexprime_4.jpg",
      ],
    ),
    ProjectItem(
      title: "Al Khalifa Food Delivery",
      subtitle: "On-Demand Food Logistics",
      platform: "Google Play Store",
      platformIcon: Icons.android_rounded,
      badgeColor: Color(0xFFF59E0B),
      storeUrl: "https://play.google.com/store/apps/details?id=com.alkhalifa.alkhalifa",
      storeButtonText: "Google Play",
      description:
          "A full-lifecycle food logistics mobile application featuring live menu catalog browsing, "
          "automated ordering workflows, SSLCommerz online payments, and real-time GPS fee calculations.",
      keyFeatures: [
        "Live restaurant catalog browsing with category filtering and instant search.",
        "Integrated SSLCommerz payment gateway for multi-channel secure payments in Bangladesh.",
        "Dynamic GPS-based delivery fee calculations and live driver location tracking.",
        "Aggressive image precaching and optimized widget rendering tree.",
        "Offline-ready local caching using GetStorage for instant repeat order placements.",
      ],
      responsibilities: [
        "Architected frontend mobile architecture integrated with FastAPI backend.",
        "Integrated SSLCommerz payment gateway with callback handling and invoice verification.",
        "Engineered real-time GPS geolocation and delivery fee estimation algorithms.",
        "Optimized image precaching reducing memory footprint by 35% on low-end Android devices.",
        "Published and maintained the production application on Google Play Console.",
      ],
      techStack: ["Flutter", "FastAPI", "SSLCommerz", "GetStorage", "Geolocation", "Google Maps"],
    ),
    ProjectItem(
      title: "Dalsan Digital Market",
      subtitle: "E-Commerce Mobile Application",
      platform: "Google Play Store",
      platformIcon: Icons.android_rounded,
      badgeColor: Color(0xFF10B981),
      storeUrl: "https://play.google.com/store/apps/details?id=com.aliboorow.dalsandigitalmarket",
      storeButtonText: "Google Play",
      description:
          "A high-performance cross-platform e-commerce mobile application bridging international trade (China to Somalia). "
          "Enables customers to browse dynamic product catalogs, search with debounced queries, generate PDF catalogs on-device, "
          "and purchase goods directly via automated WhatsApp integration.",
      keyFeatures: [
        "Developed a high-performance cross-platform e-commerce app enabling customers to browse and purchase international goods directly via automated WhatsApp integration.",
        "Implemented robust reactive state management using Flutter Riverpod (v3) leveraging FutureProviders, AutoDispose, and Family modifiers for efficient lifecycle and cache management.",
        "Built an optimized product catalog with multi-category filtering, responsive image gallery with zoom support, and real-time debounced product search (350ms) to minimize network payload.",
        "Engineered a clean networking layer using Dio with interceptors, global error handling, and connectivity monitoring (ConnectivityPlus) for seamless offline/online state transitions.",
        "Integrated on-device PDF generation and document sharing for product catalogs using the Dart PDF and Printing packages.",
        "Utilized GoRouter for declarative routing and Skeletonizer for skeleton shimmer loading effects, delivering a 60fps polished user experience.",
      ],
      responsibilities: [
        "Architected the application from scratch using Flutter and Riverpod with clean repository patterns.",
        "Engineered automated WhatsApp checkout pipeline streamlining direct customer-to-merchant purchasing.",
        "Built debounced search engine and dynamic multi-level category navigation for the international catalog.",
        "Implemented client-side PDF document generation and invoice/catalog sharing using Dart PDF and Printing packages.",
        "Optimized UI rendering performance with Skeletonizer shimmer placeholders and 60 FPS fluidity.",
        "Published and deployed the application to Google Play Console.",
      ],
      techStack: [
        "Flutter",
        "Dart",
        "Riverpod",
        "GoRouter",
        "Dio",
        "REST API",
        "Socket.IO",
        "PDF/Printing",
        "Skeletonizer",
      ],
      screenshots: [
        "assets/images/projects/dalsan_1.jpg",
        "assets/images/projects/dalsan_2.jpg",
        "assets/images/projects/dalsan_3.jpg",
        "assets/images/projects/dalsan_4.jpg",
      ],
    ),
  ];

  // Enterprise Systems, In-Development & Plugin Projects
  static const List<ProjectItem> otherProjects = [
    ProjectItem(
      title: "InstaLive",
      subtitle: "Live Streaming & Social Commerce",
      platform: "Real-Time Streaming App",
      platformIcon: Icons.videocam_outlined,
      badgeColor: Color(0xFF8B5CF6),
      storeUrl: null,
      storeButtonText: "View Details",
      description:
          "InstaLive is a Flutter-based live streaming application that enables creators and businesses "
          "to engage with their audience through real-time video streaming. The app also includes secure "
          "payments, instant messaging, and a scalable architecture for a seamless user experience.",
      keyFeatures: [
        "Real-time live video streaming powered by LiveKit.",
        "One-to-one real-time messaging system.",
        "Secure online payments integrated with Stripe Payment Gateway.",
        "User authentication and profile management.",
        "Interactive live streaming experience with audience engagement.",
        "Responsive and modern UI optimized for mobile devices.",
        "Scalable and maintainable project structure using Get CLI Architecture.",
      ],
      responsibilities: [
        "Developed the complete Flutter application using GetX for state management.",
        "Implemented real-time live streaming with LiveKit.",
        "Built the in-app messaging system for seamless communication.",
        "Integrated Stripe for secure payment processing.",
        "Structured the project using Get CLI Architecture for better scalability and maintainability.",
        "Connected the application with backend APIs and optimized performance for a smooth user experience.",
      ],
      techStack: ["Flutter", "Dart", "GetX", "Get CLI", "LiveKit", "Stripe", "REST API", "Git & GitHub"],
    ),
    ProjectItem(
      title: "Belwork",
      subtitle: "Multi-Role On-Demand Artisan & Home Asset Maintenance Platform",
      platform: "On-Demand Marketplace & Escrow",
      platformIcon: Icons.home_repair_service_outlined,
      badgeColor: Color(0xFF10B981),
      storeUrl: null,
      storeButtonText: "View Architecture",
      description:
          "A comprehensive Flutter-based marketplace connecting homeowners, independent artisans, and corporate field service teams with real-time routing, digital escrow, and regulatory compliance. Built for the European market to unify the home maintenance lifecycle, statutory inspection planning, and regional subsidy tracking into a secure cross-platform mobile ecosystem.",
      keyFeatures: [
        "Architected a production-grade multi-tenant Flutter application supporting 3 distinct roles (Customer, Independent Artisan, and Company Employee) with role-based routing using GoRouter.",
        "Integrated Riverpod for robust, asynchronous state management with custom state observation and decoupled data repositories.",
        "Engineered a real-time messaging and negotiation engine using Socket.io, enabling instant communication, digital quote approvals (Devis), and status synchronizations.",
        "Built cost-effective mapping and location-based discovery utilizing OpenStreetMap (Leaflet) and Haversine geospatial calculations for dispatch zone filtering.",
        "Implemented end-to-end security workflows featuring Hardware-backed Secure Storage, Biometric authentication, and social sign-in (Google & Apple Sign-In).",
        "Automated home maintenance tracking with Annual Statutory Inspection planners and Belgium-specific regional subsidy monitors (Flanders, Wallonia, Brussels).",
        "Implemented full internationalization (i18n) with dynamic runtime switching across 13+ languages (optimized for European multilingual markets).",
      ],
      responsibilities: [
        "Architected multi-tenant mobile client ensuring zero permission leaks between customer and contractor navigation trees based on authentication tokens.",
        "Eliminated expensive Google Maps API billing by integrating OpenStreetMap (flutter_map + latlong2) with custom interactive pin dropping and reverse geocoding, reducing third-party API costs by 100%.",
        "Engineered milestone & digital escrow release workflow where funds are securely held and released only upon verifiable before-and-after photographic evidence.",
        "Protected sensitive financial transactions using hardware-isolated storage (flutter_secure_storage) paired with biometric authentication and automated silent JWT token refresh via Dio interceptors.",
        "Unified European compliance workflows with automated statutory inspection planners and green renovation subsidy directories.",
      ],
      techStack: [
        "Flutter",
        "Dart",
        "Riverpod",
        "GoRouter",
        "Socket.io",
        "OpenStreetMap",
        "Dio",
        "Biometrics",
        "i18n",
      ],
    ),
  ];

  // Combined all projects list for easy future additions
  static List<ProjectItem> get allProjects => [...publishedProjects, ...otherProjects];

  // Technical Skills
  static const List<SkillCategory> skillCategories = [
    SkillCategory(
      name: "Core Technologies",
      icon: Icons.code_rounded,
      accentColor: Color(0xFF00D2FF),
      skills: [
        "Flutter",
        "Dart",
        "Android (Java/Kotlin)",
        "iOS (Swift)",
        "C/C++",
        "OOP Principles",
        "Data Structures",
      ],
    ),
    SkillCategory(
      name: "Architecture & State",
      icon: Icons.account_tree_rounded,
      accentColor: Color(0xFF6366F1),
      skills: [
        "Clean Architecture",
        "MVVM",
        "MVC",
        "Bloc",
        "Riverpod",
        "GetX",
        "Provider",
        "Repository Pattern",
        "SOLID Principles",
        "Reusable Widgets",
      ],
    ),
    SkillCategory(
      name: "Backend, Cloud & APIs",
      icon: Icons.cloud_queue_rounded,
      accentColor: Color(0xFF38BDF8),
      skills: [
        "REST APIs",
        "GraphQL",
        "Dio",
        "HTTP/JSON",
        "Firebase Auth",
        "Firestore",
        "FCM",
        "Crashlytics",
        "SQLite",
        "Hive",
        "SharedPrefs",
        "Postman",
      ],
    ),
    SkillCategory(
      name: "Publishing & DevOps",
      icon: Icons.settings_suggest_rounded,
      accentColor: Color(0xFF10B981),
      skills: [
        "App Store Connect",
        "Google Play Console",
        "CI/CD (GitHub Actions)",
        "Git",
        "GitHub",
        "Profiling & DevTools",
        "VS Code",
        "Android Studio",
      ],
    ),
    SkillCategory(
      name: "Integrations & Hardware",
      icon: Icons.bolt_rounded,
      accentColor: Color(0xFFEC4899),
      skills: [
        "Stripe",
        "SSLCommerz",
        "RevenueCat / IAP",
        "Google Maps",
        "Geolocation",
        "WebSockets",
        "LiveKit",
        "Zegocloud",
        "Agora",
      ],
    ),
  ];

  // Education & Training
  static const List<EducationItem> education = [
    EducationItem(
      degree: "B.Sc. in Computer Science & Engineering",
      institution: "City University",
      period: "12/2018 – 02/2023",
      location: "Dhaka, Bangladesh",
      score: "3.16 / 4.0",
      scoreLabel: "CGPA",
    ),
  ];

  static const List<TrainingItem> training = [
    TrainingItem(
      title: "Mastering Flutter for Mobile Apps Development",
      institution: "Bangladesh Institute of IT Management (BITM)",
      period: "March 2025 – June 2025",
    ),
    TrainingItem(
      title: "App Development with Flutter",
      institution: "Ostad Ltd.",
      period: "April 2023 – October 2023",
    ),
  ];
}
