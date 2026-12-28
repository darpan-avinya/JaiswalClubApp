import '../../../core/error/exceptions.dart';
import '../../../core/error/failures.dart';
import '../../../core/error/result.dart';
import '../../../core/pagination/paged.dart';
import '../models/content_models.dart';
import 'content_data_source.dart';

/// Public information: notices, trustee message, office bearers, gallery,
/// videos and contact details.
abstract class ContentRepository {
  Future<Result<Paged<Notice>>> getNotices(int page);
  Future<Result<Paged<TrusteeMessage>>> getTrusteeMessages(int page);
  Future<Result<Paged<OfficeBearer>>> getOfficeBearers(int page);
  Future<Result<Paged<Album>>> getAlbums(int page);
  Future<Result<List<GalleryPhoto>>> getPhotos(String albumId);
  Future<Result<Paged<Video>>> getVideos(int page);
  Future<Result<ContactInfo>> getContact();
}

class ContentRepositoryImpl implements ContentRepository {
  const ContentRepositoryImpl(this._source);

  final ContentDataSource _source;

  // A lost connection comes back from the data source as a NetworkException.
  Future<Result<T>> _run<T>(Future<T> Function() request) async {
    try {
      return Success(await request());
    } on AppException catch (e) {
      return ErrorResult(Failure.fromException(e));
    }
  }

  @override
  Future<Result<Paged<Notice>>> getNotices(int page) =>
      _run(() => _source.getNotices(page));

  @override
  Future<Result<Paged<TrusteeMessage>>> getTrusteeMessages(int page) =>
      _run(() => _source.getTrusteeMessages(page));

  @override
  Future<Result<Paged<OfficeBearer>>> getOfficeBearers(int page) =>
      _run(() => _source.getOfficeBearers(page));

  @override
  Future<Result<Paged<Album>>> getAlbums(int page) =>
      _run(() => _source.getAlbums(page));

  @override
  Future<Result<List<GalleryPhoto>>> getPhotos(String albumId) =>
      _run(() => _source.getPhotos(albumId));

  @override
  Future<Result<Paged<Video>>> getVideos(int page) =>
      _run(() => _source.getVideos(page));

  @override
  Future<Result<ContactInfo>> getContact() => _run(_source.getContact);
}
