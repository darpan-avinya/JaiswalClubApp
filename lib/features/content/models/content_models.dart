import 'package:equatable/equatable.dart';

class Attachment extends Equatable {
  const Attachment({this.name = '', this.url});

  /// The API gives no file name.
  final String name;
  final String? url;

  @override
  List<Object?> get props => [name, url];
}

class Notice extends Equatable {
  const Notice({
    required this.title,
    this.date,
    this.body = '',
    this.imageUrl,
    this.attachment,
  });

  final String title;
  final DateTime? date;
  final String body;
  final String? imageUrl;
  final Attachment? attachment;

  @override
  List<Object?> get props => [title, date, body, imageUrl, attachment];
}

class TrusteeMessage extends Equatable {
  const TrusteeMessage({
    required this.name,
    required this.message,
    this.title = '',
    this.designation = '',
    this.photoUrl,
  });

  final String name;
  final String title;
  final String message;
  final String designation;
  final String? photoUrl;

  @override
  List<Object?> get props => [name, title, message, designation, photoUrl];
}

enum BearerLevel { national, state, city }

class OfficeBearer extends Equatable {
  const OfficeBearer({
    required this.name,
    required this.role,
    required this.level,
    this.city = '',
    this.phone,
    this.sharesPhone = true,
    this.photoUrl,
  });

  final String name;
  final String role;
  final BearerLevel level;
  final String city;

  /// Shown only after login.
  final String? phone;

  /// Off when the office does not want this number shown at all.
  final bool sharesPhone;
  final String? photoUrl;

  @override
  List<Object?> get props => [
    name,
    role,
    level,
    city,
    phone,
    sharesPhone,
    photoUrl,
  ];
}

class Album extends Equatable {
  const Album({
    required this.id,
    required this.title,
    this.photoCount = 0,
    this.coverUrl,
  });

  final String id;
  final String title;
  final int photoCount;
  final String? coverUrl;

  @override
  List<Object?> get props => [id, title, photoCount, coverUrl];
}

class GalleryPhoto extends Equatable {
  const GalleryPhoto({this.url});

  final String? url;

  @override
  List<Object?> get props => [url];
}

class Video extends Equatable {
  const Video({required this.title, required this.url, this.thumbnailUrl});

  final String title;
  final String url;
  final String? thumbnailUrl;

  @override
  List<Object?> get props => [title, url, thumbnailUrl];
}

class ContactInfo extends Equatable {
  const ContactInfo({
    this.address = '',
    this.phone = '',
    this.alternatePhone = '',
    this.email = '',
    this.officeHours = '',
    this.whatsApp = '',
    this.facebook = '',
    this.instagram = '',
    this.youtube = '',
    this.mapUrl = '',
  });

  final String address;
  final String phone;
  final String alternatePhone;
  final String email;
  final String officeHours;
  final String whatsApp;
  final String facebook;
  final String instagram;
  final String youtube;
  final String mapUrl;

  bool get isEmpty => props.every((value) => value == '');

  @override
  List<Object?> get props => [
    address,
    phone,
    alternatePhone,
    email,
    officeHours,
    whatsApp,
    facebook,
    instagram,
    youtube,
    mapUrl,
  ];
}
