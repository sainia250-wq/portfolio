class AppConstants {
  static const String name = "Ankit Saini";
  static const String title = "Flutter Developer";
  static const List<String> roles = [
    "Flutter Developer",
    "Mobile App Engineer",
    "UI/UX Enthusiast",
    "Dart Developer",
  ];
  static const String bio = "Flutter Developer with 3+ years of professional experience building scalable Android and iOS applications using Flutter and Dart.";
  static const String location = "Jaipur, Rajasthan, India";
  static const String email = "sainia250@gmail.com";
  static const String phone = "+91 8384959470";
  static const String website = "ankitsaini.tech";
  static const String linkedin = "https://www.linkedin.com/in/ankit-saini-062800272";
  static const String github = "https://github.com/sainia250-wq";
  
  // High-quality tech profile image or placeholder
  static const String profileImage = "assets/images/profile.png";

  // Resume Download link pointing to local web asset
  static const String resumeUrl = "resume.pdf";

  // Skills
  static const List<Map<String, dynamic>> skills = [
    {"name": "Flutter", "level": 0.95, "iconName": "flutter"},
    {"name": "Dart", "level": 0.90, "iconName": "dart"},
    {"name": "Firebase", "level": 0.85, "iconName": "firebase"},
    {"name": "Firestore", "level": 0.85, "iconName": "firestore"},
    {"name": "Firebase Auth", "level": 0.85, "iconName": "auth"},
    {"name": "REST APIs", "level": 0.90, "iconName": "api"},
    {"name": "Git & GitHub", "level": 0.85, "iconName": "git"},
    {"name": "Android Studio", "level": 0.80, "iconName": "android"},
    {"name": "VS Code", "level": 0.85, "iconName": "vscode"},
    {"name": "UI/UX Design", "level": 0.80, "iconName": "design"},
    {"name": "App Optimization", "level": 0.85, "iconName": "optimization"},
  ];

  // Areas of Expertise
  static const List<Map<String, String>> expertise = [
    {
      "title": "Cross-Platform Mobile Development",
      "description": "Building pixel-perfect, highly responsive Android and iOS apps with single-codebase Flutter technology.",
      "icon": "mobile",
    },
    {
      "title": "Backend Integration & Firebase",
      "description": "Seamless integration of Firestore, Firebase Authentication, Cloud Storage, and Push Notifications.",
      "icon": "database",
    },
    {
      "title": "API & Networking",
      "description": "Robust integration of complex REST APIs, local database caching, offline synchronization, and state management.",
      "icon": "sync",
    },
    {
      "title": "Performance Optimization",
      "description": "Specialized in profiling memory usage, rendering latency, widget rebuild optimizations, and bundle size reduction.",
      "icon": "speed",
    },
  ];

  // Work Experience
  static const List<Map<String, dynamic>> experience = [
    {
      "role": "Flutter Developer",
      "company": "Tech Binary (Blueberry Group)",
      "period": "December 2024 - Present",
      "responsibilities": [
        "Led Flutter application development and implemented key product features.",
        "Optimized app performance, reducing startup latency and visual frame lag.",
        "Conducted code maintenance, peer reviews, and refactored legacy systems for scalability.",
        "Integrated complex REST APIs, local cache layers, and background workers."
      ]
    },
    {
      "role": "Flutter Developer",
      "company": "Cubatic Technologies Pvt Ltd",
      "period": "April 2023 - November 2024",
      "responsibilities": [
        "Developed and maintained cross-platform Flutter applications for Android and iOS.",
        "Integrated Firebase Authentication, Firestore databases, and Real-time messaging configurations.",
        "Collaborated with backend teams to design and implement REST APIs and websocket protocols.",
        "Managed successful production deployments to Google Play Store and Apple App Store."
      ]
    }
  ];

  // Projects
  static const List<Map<String, String>> projects = [
    {
      "name": "Farm Eazy",
      "company": "BBG Group",
      "description": "A comprehensive agricultural platform designed to empower farmers with automated supply chains, crop health tracking, and smart resource management.",
      "image": "https://images.unsplash.com/photo-1593113598332-cd288d649433?fit=crop&w=600&h=400",
      "tech": "Flutter, Dart, Firebase, REST APIs",
      "link": "https://play.google.com/store/apps/details?id=com.farm.eazy&hl=en",
    },
    {
      "name": "BBG Group",
      "company": "BBG Group",
      "description": "Internal business solutions app facilitating field service requests, employee task boards, and asset management dashboards for BBG Group.",
      "image": "https://images.unsplash.com/photo-1460925895917-afdab827c52f?fit=crop&w=600&h=400",
      "tech": "Flutter, State Management, Node.js API",
      "link": "https://apps.apple.com/in/app/bbg-group/id6758660696",
    },
    {
      "name": "Krishi Seva",
      "company": "Independent Project",
      "description": "An intuitive local portal app connecting Indian farmers directly to distributors, providing up-to-date mandi pricing information and expert advice.",
      "image": "https://images.unsplash.com/photo-1592982537447-7440770cbfc9?fit=crop&w=600&h=400",
      "tech": "Flutter, Firebase Firestore, Push Notifications",
      "link": "https://play.google.com/store/apps/details?id=com.krishy.seva&hl=en",
    },
    {
      "name": "Next Holidays",
      "company": "Tech Binary",
      "description": "A booking and holiday scheduling mobile app with dynamic hotel listings, payment gateway integrations, and personalized itinerary generators.",
      "image": "https://images.unsplash.com/photo-1488646953014-85cb44e25828?fit=crop&w=600&h=400",
      "tech": "Flutter, REST APIs, Razorpay SDK, Google Maps",
      "link": "https://apps.apple.com/in/app/next-holidays/id6749560329",
    },
    {
      "name": "Blueberry Traveler",
      "company": "Tech Binary",
      "description": "A navigation-guided social travel app for tourists, featuring offline routing maps, group expense splitting, and local guide matching features.",
      "image": "https://images.unsplash.com/photo-1501785888041-af3ef285b470?fit=crop&w=600&h=400",
      "tech": "Flutter, Mapbox API, Firebase Firestore",
      "link": "https://play.google.com/store/apps/details?id=com.blueberrytraveler.ap&hl=en",
    },
    {
      "name": "Jeevantika Innovations",
      "company": "Cubatic Technologies",
      "description": "IoT-enabled smart hardware control app connecting Flutter interfaces via BLE and MQTT protocols to modern eco-friendly agricultural machinery.",
      "image": "https://images.unsplash.com/photo-1518770660439-4636190af475?fit=crop&w=600&h=400",
      "tech": "Flutter, Bluetooth LE, MQTT, Lottie Animations",
      "link": "https://jeevantikainnovations.com/jeevantika_innovations",
    },
  ];

  static const List<Map<String, String>> education = [
    {
      "degree": "Master of Commerce (M.Com)",
      "institution": "Rajasthan University, Jaipur",
    },
    {
      "degree": "Bachelor of Business Administration (BBA)",
      "institution": "Maharishi Arvind Institute of Science & Management, Jaipur",
    }
  ];
}
