import 'package:flutter/widgets.dart' show Alignment;

class Profile {
  const Profile({
    required this.nameAr,
    required this.nameEn,
    required this.title,
    required this.tagline,
    required this.about,
    required this.skills,
    required this.photo,
    required this.email,
    this.whatsapp,
    this.linkedin,
    this.github,
  });

  final String nameAr;
  final String nameEn;
  final String title;
  final String tagline;
  final String about;
  final List<String> skills;
  final String photo;
  final String email;

  /// International format without '+' or spaces, e.g. 201012345678
  final String? whatsapp;
  final String? linkedin;
  final String? github;
}

class Project {
  const Project({
    required this.title,
    required this.type,
    required this.description,
    required this.tags,
    required this.images,
    this.cardAlignment = Alignment.center,
    this.galleryImageWidth,
    this.liveUrl,
    this.codeUrl,
  });

  final String title;
  final String type;
  final String description;
  final List<String> tags;
  final List<String> images;
  final Alignment cardAlignment;
  final double? galleryImageWidth;
  final String? liveUrl;
  final String? codeUrl;
}

class Certificate {
  const Certificate({
    required this.title,
    required this.subtitle,
    required this.issuer,
    required this.period,
    required this.image,
  });

  final String title;
  final String subtitle;
  final String issuer;
  final String period;
  final String image;
}

const profile = Profile(
  nameAr: 'Abdulrahman Ramzy',
  nameEn: 'Abdulrahman Ramzy',
  title: 'Flutter Developer',
  tagline:
      'I help businesses grow by building fast mobile apps and responsive websites from a single codebase.',
  about:
      'Flutter developer and graduate of the Digital Egypt Pioneers Initiative '
      '(DEPI) Cross-Platform Mobile App Development track, where I also served '
      'as a team leader. I turn ideas into clear, fast, user-friendly apps with '
      'strong attention to UI detail and smooth user experience.',
  skills: [
    'Flutter',
    'Dart',
    'Cross Platform',
    'State Management',
    'REST APIs',
    'Firebase',
    "Supabase",
    'Git & GitHub',
    'UI Implementation',
  ],
  photo: 'assets/images/profile.jpg',
  email: 'your-email@example.com',
  whatsapp: null,
  linkedin: null,
  github: null,
);

const projects = <Project>[
  Project(
    title: 'Health & Care',
    type: 'Mobile App',
    description:
        'Doctor appointment booking app: sign up and sign in, browse doctors '
        'by specialty, view doctor details, book appointments by selecting day '
        'and time, and track bookings and profile.',
    tags: ['Flutter', 'Dart', 'Mobile App'],
    images: ['assets/images/health_care.jpg'],
    cardAlignment: Alignment.topCenter,
    galleryImageWidth: 340,
  ),
  Project(
    title: 'MyNotes',
    type: 'Mobile App',
    description:
        'Clean note-taking app: account creation and sign-in, color-coded '
        'notes, quick search, and a side drawer for account and settings.',
    tags: ['Flutter', 'Dart', 'Mobile App'],
    images: ['assets/images/mynotes.jpg'],
  ),
  Project(
    title: 'Khama & Elegance Decor',
    type: 'Website',
    description:
        'Showcase website for an interior decor business specializing in '
        'curtains, shutters, doors, and parquet flooring, presenting services '
        'and products with direct contact and WhatsApp catalog links.',
    tags: ['Website', 'Responsive', 'Business Showcase'],
    images: ['assets/images/khama.webp'],
  ),
  Project(
    title: 'ZAD Care',
    type: 'E-commerce Website',
    description: 'Online store for skin, hair, body, and dental care products: '
        'featured banners and category sections, product pages with image '
        'gallery and quick add to cart, a cart with automatic discounts and a '
        'free-shipping progress bar, multiple payment options, and a '
        'light/dark theme switch.',
    tags: ['E-commerce', 'Responsive', 'Dark Mode'],
    images: ['assets/images/zadd.webp'],
  ),
  Project(
    title: 'Lantana Perfumes',
    type: 'E-commerce Website',
    description:
        'Online perfume store with a promotional banner, a latest-arrivals '
        'section, a product listing with filtering and sorting, detailed '
        'product pages with price discounts and quantity selection, and a '
        '"Why choose us" section that builds customer trust.',
    tags: ['E-commerce', 'Responsive', 'Arabic RTL'],
    images: ['assets/images/lana.webp'],
  ),
  Project(
    title: 'Elegant Home',
    type: 'E-commerce Website',
    description:
        'Home decor store covering candles, trays, incense burners, tableware '
        'sets, and artificial plants: a category browser, discounted-products '
        'listing, a shopping cart with coupon codes and reward points, a '
        'bottom navigation bar for mobile, and a WhatsApp contact button.',
    tags: ['E-commerce', 'Responsive', 'Arabic RTL'],
    images: ['assets/images/elel.webp'],
  ),
];

const certificates = <Certificate>[
  Certificate(
    title: 'Digital Egypt Pioneers Initiative (DEPI)',
    subtitle: 'Software Development – Cross-Platform Mobile App Developer',
    issuer: 'Ministry of Communications and Information Technology – Egypt',
    period: 'Nov 2025 – Jul 2026',
    image: 'assets/images/cert_achievement.jpg',
  ),
  Certificate(
    title: 'Certificate of Appreciation – Team Leader',
    subtitle: 'Leadership & Capstone Team Coordination',
    issuer: 'Ministry of Communications and Information Technology – Egypt',
    period: 'Nov 2025 – Jul 2026',
    image: 'assets/images/cert_appreciation.jpg',
  ),
];
