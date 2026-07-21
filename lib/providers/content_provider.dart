import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ContentProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Hero Section Data
  String _heroTitle = 'Simple, stress-free accounting for growing businesses';
  String _heroSubtitle =
      'MFT_ACCOUNTING handles bookkeeping, tax, and compliance so you can focus on growth. Flat pricing, fast support, zero jargon.';
  String _heroBadge = 'Trusted Tax & Accounting — Since 2015';

  // Stats Data
  String _clientsCount = '250+';
  String _filingRate = '98%';
  String _responseTime = '24h';

  // About Section Data
  String _aboutTitle = 'About MFT_ACCOUNTING';
  String _aboutDescription1 =
      "We're a team of chartered accountants, tax specialists, and finance ops experts. We combine modern tools with proven processes to give you clarity, speed, and compliance.";
  String _aboutDescription2 =
      'Our promise: no surprises. Fixed fees, proactive communication, and documentation you can understand.';

  String _selectedPlan = 'General inquiry';
  String get selectedPlan => _selectedPlan;

  void setSelectedPlan(String plan) {
    _selectedPlan = plan;
    notifyListeners();
  }

  // Services Data
  List<Map<String, dynamic>> _services = [
    {
      'icon': 'receipt_long',
      'title': 'Bookkeeping',
      'description': 'Accurate monthly books and reports.',
      'image': 'assets/images/bookkeeping.jpg',
    },
    {
      'icon': 'calculate',
      'title': 'VAT & CORPORATE TAX',
      'description': 'On-time returns with expert review.',
      'image': 'assets/images/VAT.jpg',
    },
    {
      'icon': 'query_stats',
      'title': 'Financial Analytics',
      'description': 'Dashboards and cash-flow insights.',
      'image': 'assets/images/Financial.jpg',
    },
    {
      'icon': 'gavel',
      'title': 'Compliance',
      'description': 'ROC, payroll, and statutory filings.',
      'image': 'assets/images/Compliance.jpg',
    },
    {
      'icon': 'support_agent',
      'title': 'Advisory',
      'description': 'Budgeting, forecasting, and CFO on call.',
      'image': 'assets/images/Advisory.jpg',
    },
    {
      'icon': 'rocket_launch',
      'title': 'Startup Setup',
      'description': 'Entity incorporation & registrations.',
      'image': 'assets/images/Startup.jpg',
    },
  ];

  // Testimonials Data
  List<Map<String, String>> _testimonials = [
    {
      'quote':
          'They migrated our messy books and set up clean processes. The dashboard is a lifesaver.',
      'name': 'Anita R.',
      'role': 'Founder, D2C',
    },
    {
      'quote':
          'We never miss a filing now. The team is responsive and professional.',
      'name': 'Rahul M.',
      'role': 'Director, SaaS',
    },
    {
      'quote': 'Clear pricing and genuine advice — highly recommend.',
      'name': 'Jaspreet K.',
      'role': 'Owner, Retail',
    },
    {
      'quote': 'Their cash‑flow insights helped us plan inventory better.',
      'name': 'Meera P.',
      'role': 'COO, Manufacturing',
    },
  ];

  // Pricing Data
  List<Map<String, dynamic>> _pricingPlans = [
    {
      'name': 'Starter',
      'price': 'AED 999/mo',
      'features': ['Monthly bookkeeping', 'VAT filings', 'Email support'],
      'featured': false,
    },
    {
      'name': 'Growth',
      'price': 'AED 9,999/mo',
      'features': [
        'Everything in Starter',
        'Payroll & TDS',
        'Quarterly CFO call',
      ],
      'featured': true,
    },
    {
      'name': 'Scale',
      'price': 'AED 19,999/mo',
      'features': [
        'Advanced reporting',
        'ROC & secretarial',
        'Priority support',
      ],
      'featured': false,
    },
  ];

  // Contact Info
  String _companyEmail = 'mohamedfahad155@gmail.com';
  String _companyPhone = '+971 521912200';
  String _linkedin = 'https://www.linkedin.com/in/mft-acc/';

  // FAQ Data
  List<Map<String, String>> _faqs = [
    {
      'question': 'Do you work with startups?',
      'answer': 'Yes! We have special pricing and fast setup.',
    },
    {
      'question': 'Can you migrate from my current accountant?',
      'answer': "Absolutely — we'll coordinate and ensure continuity.",
    },
    {
      'question': 'Which tools do you use?',
      'answer': 'We work with Zoho, Tally, QuickBooks, and your bank feeds.',
    },
    {
      'question': 'How fast is onboarding?',
      'answer': 'Most accounts go live in 7—10 business days.',
    },
  ];

  // Getters
  String get heroTitle => _heroTitle;
  String get heroSubtitle => _heroSubtitle;
  String get heroBadge => _heroBadge;
  String get clientsCount => _clientsCount;
  String get filingRate => _filingRate;
  String get responseTime => _responseTime;
  String get aboutTitle => _aboutTitle;
  String get aboutDescription1 => _aboutDescription1;
  String get aboutDescription2 => _aboutDescription2;
  List<Map<String, dynamic>> get services => _services;
  List<Map<String, String>> get testimonials => _testimonials;
  List<Map<String, dynamic>> get pricingPlans => _pricingPlans;
  String get companyEmail => _companyEmail;
  String get companyPhone => _companyPhone;
  String get linkedin => _linkedin;
  List<Map<String, String>> get faqs => _faqs;

  // Update Methods
  Future<void> updateHeroContent(
    String title,
    String subtitle,
    String badge,
  ) async {
    _heroTitle = title;
    _heroSubtitle = subtitle;
    _heroBadge = badge;
    notifyListeners();
    await _saveToFirestore('hero', {
      'title': title,
      'subtitle': subtitle,
      'badge': badge,
    });
  }

  Future<void> updateStats(
    String clients,
    String filing,
    String response,
  ) async {
    _clientsCount = clients;
    _filingRate = filing;
    _responseTime = response;
    notifyListeners();
    await _saveToFirestore('stats', {
      'clients': clients,
      'filing': filing,
      'response': response,
    });
  }

  Future<void> updateAbout(String title, String desc1, String desc2) async {
    _aboutTitle = title;
    _aboutDescription1 = desc1;
    _aboutDescription2 = desc2;
    notifyListeners();
    await _saveToFirestore('about', {
      'title': title,
      'description1': desc1,
      'description2': desc2,
    });
  }

  Future<void> updateServices(List<Map<String, dynamic>> services) async {
    _services = services;
    notifyListeners();
    await _saveToFirestore('services', {'list': services});
  }

  Future<void> updateTestimonials(
    List<Map<String, String>> testimonials,
  ) async {
    _testimonials = testimonials;
    notifyListeners();
    await _saveToFirestore('testimonials', {'list': testimonials});
  }

  Future<void> updatePricing(List<Map<String, dynamic>> plans) async {
    _pricingPlans = plans;
    notifyListeners();
    await _saveToFirestore('pricing', {'plans': plans});
  }

  Future<void> updateContactInfo(
    String email,
    String phone,
    String linkedin,
  ) async {
    _companyEmail = email;
    _companyPhone = phone;
    _linkedin = linkedin;
    notifyListeners();
    await _saveToFirestore('contact', {
      'email': email,
      'phone': phone,
      'linkedin': linkedin,
    });
  }

  Future<void> updateFAQs(List<Map<String, String>> faqs) async {
    _faqs = faqs;
    notifyListeners();
    await _saveToFirestore('faqs', {'list': faqs});
  }

  Future<void> _saveToFirestore(
    String collection,
    Map<String, dynamic> data,
  ) async {
    try {
      await _firestore.collection('content').doc(collection).set(data);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving to Firestore: $e');
      }
    }
  }

  Future<void> loadFromFirestore() async {
    try {
      final docs = await _firestore.collection('content').get();
      for (var doc in docs.docs) {
        final data = doc.data();
        switch (doc.id) {
          case 'hero':
            _heroTitle = data['title'] ?? _heroTitle;
            _heroSubtitle = data['subtitle'] ?? _heroSubtitle;
            _heroBadge = data['badge'] ?? _heroBadge;
            break;
          case 'stats':
            _clientsCount = data['clients'] ?? _clientsCount;
            _filingRate = data['filing'] ?? _filingRate;
            _responseTime = data['response'] ?? _responseTime;
            break;
          case 'about':
            _aboutTitle = data['title'] ?? _aboutTitle;
            _aboutDescription1 = data['description1'] ?? _aboutDescription1;
            _aboutDescription2 = data['description2'] ?? _aboutDescription2;
            break;
          case 'services':
            if (data['list'] != null) {
              _services = List<Map<String, dynamic>>.from(data['list']);
            }
            break;
          case 'testimonials':
            if (data['list'] != null) {
              _testimonials = List<Map<String, String>>.from(
                data['list'].map((item) => Map<String, String>.from(item)),
              );
            }
            break;
          case 'pricing':
            if (data['plans'] != null) {
              _pricingPlans = List<Map<String, dynamic>>.from(data['plans']);
            }
            break;
          case 'contact':
            _companyEmail = data['email'] ?? _companyEmail;
            _companyPhone = data['phone'] ?? _companyPhone;
            _linkedin = data['linkedin'] ?? _linkedin;
            break;
          case 'faqs':
            if (data['list'] != null) {
              _faqs = List<Map<String, String>>.from(
                data['list'].map((item) => Map<String, String>.from(item)),
              );
            }
            break;
        }
      }
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading from Firestore: $e');
      }
    }
  }
}
