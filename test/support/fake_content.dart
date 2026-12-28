import 'package:jaiswal_club/core/pagination/paged.dart';
import 'package:jaiswal_club/features/content/models/content_models.dart';
import 'package:jaiswal_club/features/content/repository/content_data_source.dart';

/// Sample public information, in the chosen language like the API is expected
/// to answer. Used by tests and by preview_main.dart only.
class ContentMockDataSource implements ContentDataSource {
  const ContentMockDataSource(this._languageCode);

  final String? Function() _languageCode;

  String _pick(String en, String gu, String hi) => switch (_languageCode()) {
    'gu' => gu,
    'hi' => hi,
    _ => en,
  };

  @override
  Future<Paged<Notice>> getNotices(int page) async => Paged([
    Notice(
      title: _pick(
        'Annual General Meeting',
        'વાર્ષિક સામાન્ય સભા',
        'वार्षिक आम सभा',
      ),
      date: DateTime(2027, 1, 5),
      body: _pick(
        'All members are invited to the Annual General Meeting. Agenda: '
            'yearly accounts, new office bearers and upcoming events.',
        'વાર્ષિક સામાન્ય સભામાં બધા સભ્યોને આમંત્રણ છે. એજન્ડા: વાર્ષિક હિસાબ, '
            'નવા હોદ્દેદારો અને આવનારા કાર્યક્રમો.',
        'वार्षिक आम सभा में सभी सदस्य आमंत्रित हैं। एजेंडा: वार्षिक हिसाब, '
            'नए पदाधिकारी और आने वाले कार्यक्रम।',
      ),
      attachment: const Attachment(name: 'agm-agenda.pdf'),
    ),
    Notice(
      title: _pick(
        'Scholarship forms open',
        'શિષ્યવૃત્તિ ફોર્મ શરૂ',
        'छात्रवृत्ति फॉर्म शुरू',
      ),
      date: DateTime(2026, 12, 28),
    ),
    Notice(
      title: _pick(
        'Samuh Vivah registration',
        'સમૂહ વિવાહ નોંધણી',
        'सामूहिक विवाह पंजीकरण',
      ),
      date: DateTime(2026, 12, 20),
    ),
  ]);

  @override
  Future<Paged<TrusteeMessage>> getTrusteeMessages(int page) async => Paged([
    TrusteeMessage(
      title: _pick('Our unity', 'આપણી એકતા', 'हमारी एकता'),
      name: _pick(
        'Shri (Trustee Name)',
        'શ્રી (ટ્રસ્ટીનું નામ)',
        'श्री (ट्रस्टी का नाम)',
      ),
      designation: _pick(
        'Managing Trustee',
        'મેનેજિંગ ટ્રસ્ટી',
        'प्रबंध ट्रस्टी',
      ),
      message: _pick(
        'Our strength is our unity. Jaiswal Club works for equality, culture '
            'and the growth of our youth. I invite every family to join.',
        'આપણી એકતા એ જ આપણી શક્તિ છે. જયસ્વાલ ક્લબ સમાનતા, સંસ્કૃતિ અને '
            'યુવાનોના વિકાસ માટે કામ કરે છે. દરેક પરિવારને જોડાવા આમંત્રણ છે.',
        'हमारी एकता ही हमारी शक्ति है। जायसवाल क्लब समानता, संस्कृति और '
            'युवाओं के विकास के लिए काम करता है। हर परिवार को जुड़ने का निमंत्रण है।',
      ),
    ),
  ]);

  @override
  Future<Paged<OfficeBearer>> getOfficeBearers(int page) async {
    final surat = _pick('Surat', 'સુરત', 'सूरत');
    OfficeBearer bearer(String name, String role, BearerLevel level) =>
        OfficeBearer(
          name: name,
          role: role,
          level: level,
          city: surat,
          phone: '+91 90000 00000',
        );
    return Paged([
      bearer(
        _pick('Ramesh Jaiswal', 'રમેશ જયસ્વાલ', 'रमेश जायसवाल'),
        _pick('President', 'પ્રમુખ', 'अध्यक्ष'),
        BearerLevel.national,
      ),
      bearer(
        _pick('Sunita Jaiswal', 'સુનિતા જયસ્વાલ', 'सुनीता जायसवाल'),
        _pick('Vice President', 'ઉપ પ્રમુખ', 'उपाध्यक्ष'),
        BearerLevel.state,
      ),
      bearer(
        _pick('Mahesh Jaiswal', 'મહેશ જયસ્વાલ', 'महेश जायसवाल'),
        _pick('Secretary', 'મંત્રી', 'सचिव'),
        BearerLevel.city,
      ),
      bearer(
        _pick('Kiran Jaiswal', 'કિરણ જયસ્વાલ', 'किरण जायसवाल'),
        _pick('Treasurer', 'ખજાનચી', 'कोषाध्यक्ष'),
        BearerLevel.city,
      ),
    ]);
  }

  @override
  Future<Paged<Album>> getAlbums(int page) async => Paged([
    Album(
      id: '1',
      title: _pick('Diwali Milan', 'દિવાળી મિલન', 'दिवाली मिलन'),
      photoCount: 12,
    ),
    Album(
      id: '2',
      title: _pick('Samuh Vivah', 'સમૂહ વિવાહ', 'सामूहिक विवाह'),
      photoCount: 120,
    ),
    Album(
      id: '3',
      title: _pick('Youth Sports', 'યુવા રમતોત્સવ', 'युवा खेल'),
      photoCount: 36,
    ),
  ]);

  @override
  Future<List<GalleryPhoto>> getPhotos(String albumId) async =>
      List.filled(12, const GalleryPhoto());

  @override
  Future<Paged<Video>> getVideos(int page) async => Paged([
    Video(
      title: _pick(
        'Annual Function highlights',
        'વાર્ષિક સમારોહની ઝલક',
        'वार्षिक समारोह की झलक',
      ),
      url: '',
    ),
    Video(
      title: _pick('Trustee address', 'ટ્રસ્ટીનું સંબોધન', 'ट्रस्टी का संबोधन'),
      url: '',
    ),
  ]);

  @override
  Future<ContactInfo> getContact() async => ContactInfo(
    address: _pick(
      '(Office address)',
      '(ઓફિસનું સરનામું)',
      '(कार्यालय का पता)',
    ),
    phone: '+91 90000 00000',
    email: 'office@example.com',
    officeHours: _pick(
      '10 AM to 6 PM',
      'સવારે 10 થી સાંજે 6',
      'सुबह 10 से शाम 6',
    ),
    whatsApp: '+91 90000 00000',
    facebook: 'sample',
    instagram: 'sample',
    youtube: 'sample',
  );
}

/// The office has not entered anything yet.
class EmptyContentDataSource implements ContentDataSource {
  const EmptyContentDataSource();

  @override
  Future<Paged<Notice>> getNotices(int page) async => const Paged([]);

  @override
  Future<Paged<TrusteeMessage>> getTrusteeMessages(int page) async =>
      const Paged([]);

  @override
  Future<Paged<OfficeBearer>> getOfficeBearers(int page) async =>
      const Paged([]);

  @override
  Future<Paged<Album>> getAlbums(int page) async => const Paged([]);

  @override
  Future<List<GalleryPhoto>> getPhotos(String albumId) async => const [];

  @override
  Future<Paged<Video>> getVideos(int page) async => const Paged([]);

  @override
  Future<ContactInfo> getContact() async => const ContactInfo();
}
