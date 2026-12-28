import 'package:equatable/equatable.dart';

import '../../../core/constants/app_constants.dart';

class HomeBanner extends Equatable {
  const HomeBanner({required this.title, this.subtitle = '', this.imageUrl});

  factory HomeBanner.fromJson(Map<String, dynamic> json) {
    final path = (json['image'] as Map<String, dynamic>?)?['url'] as String?;
    return HomeBanner(
      title: json['title'] as String? ?? '',
      // The API sends image paths relative to the server.
      imageUrl: path == null ? null : '${AppConstants.baseUrl}$path',
    );
  }

  final String title;
  final String subtitle;
  final String? imageUrl;

  @override
  List<Object?> get props => [title, subtitle, imageUrl];
}

class HomeNotice extends Equatable {
  const HomeNotice({
    required this.title,
    this.body = '',
    this.date,
    this.audience = '',
  });

  factory HomeNotice.fromJson(Map<String, dynamic> json) => HomeNotice(
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
    date: DateTime.tryParse(json['publishedAt'] as String? ?? '')?.toLocal(),
  );

  final String title;
  final String body;
  final DateTime? date;
  final String audience;

  @override
  List<Object?> get props => [title, body, date, audience];
}

class GuestHomeModel extends Equatable {
  const GuestHomeModel({this.banners = const [], this.latestNotice});

  factory GuestHomeModel.fromJson(Map<String, dynamic> json) {
    final notices = json['notices'] as List<dynamic>? ?? [];
    return GuestHomeModel(
      banners: [
        for (final banner in json['banners'] as List<dynamic>? ?? [])
          HomeBanner.fromJson(banner as Map<String, dynamic>),
      ],
      latestNotice: notices.isEmpty
          ? null
          : HomeNotice.fromJson(notices.first as Map<String, dynamic>),
    );
  }

  final List<HomeBanner> banners;
  final HomeNotice? latestNotice;

  @override
  List<Object?> get props => [banners, latestNotice];
}
