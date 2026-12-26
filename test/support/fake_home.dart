import 'package:jaiswal_club/features/home/models/guest_home_model.dart';
import 'package:jaiswal_club/features/home/repository/home_data_source.dart';

/// Sample content, answered in the chosen language like the API is expected to.
class HomeMockDataSource implements HomeDataSource {
  const HomeMockDataSource(this._languageCode);

  final String? Function() _languageCode;

  @override
  Future<GuestHomeModel> getGuestHome() async {
    String pick(String en, String gu, String hi) => switch (_languageCode()) {
      'gu' => gu,
      'hi' => hi,
      _ => en,
    };

    return GuestHomeModel(
      banners: [
        HomeBanner(
          title: pick(
            'Unity • Equality • Culture',
            'એકતા • સમાનતા • સંસ્કૃતિ',
            'एकता • समानता • संस्कृति',
          ),
          subtitle: pick(
            'Community news and events',
            'સમાજના સમાચાર અને કાર્યક્રમો',
            'समाज के समाचार और कार्यक्रम',
          ),
        ),
        HomeBanner(
          title: pick('Samaj Fund', 'સમાજ ફંડ', 'समाज निधि'),
          subtitle: pick(
            'Support education and weddings',
            'શિક્ષણ અને વિવાહમાં સહયોગ આપો',
            'शिक्षा और विवाह में सहयोग दें',
          ),
        ),
      ],
      latestNotice: HomeNotice(
        title: pick(
          'Annual General Meeting',
          'વાર્ષિક સામાન્ય સભા',
          'वार्षिक आम सभा',
        ),
        date: DateTime(2027, 1, 5),
        audience: pick('All members', 'બધા સભ્યો', 'सभी सदस्य'),
      ),
    );
  }
}
