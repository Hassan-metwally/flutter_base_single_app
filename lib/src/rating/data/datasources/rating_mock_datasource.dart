import '../../../../core/core.dart';
import '../../../authentication/data/models/api_user_model.dart';
import '../../domain/usecases/add_rate_usecase.dart';
import '../../domain/usecases/get_ratings_usecase.dart';
import '../models/api_rate_model.dart';
import 'rating_datasource.dart';

// @Injectable(as: RatingDatasource)
class RatingMockDatasource extends RatingDatasource {
  static const _mockDelay = Duration(milliseconds: 400);

  List<ApiRateModel> get _mockRatings => [
        ApiRateModel(
          id: 1,
          rate: 5,
          comment: 'Excellent service, highly recommended!',
          user: const ApiUserModel(
            id: 10,
            name: 'Ahmed Ali',
            mobile: '501111111',
            avatar: null,
            isVerified: true,
          ),
        ),
        ApiRateModel(
          id: 2,
          rate: 4,
          comment: 'Good experience overall, delivery was on time.',
          user: const ApiUserModel(
            id: 11,
            name: 'Sara Mohamed',
            mobile: '502222222',
            avatar: null,
            isVerified: true,
          ),
        ),
        ApiRateModel(
          id: 3,
          rate: 3,
          comment: 'Average quality, could be better.',
          user: const ApiUserModel(
            id: 12,
            name: 'Omar Hassan',
            mobile: '503333333',
            avatar: null,
            isVerified: false,
          ),
        ),
      ];

  @override
  Future<String> addRate(UpsertRateParams params) async {
    await Future<void>.delayed(_mockDelay);
    return 'Rating submitted successfully';
  }

  @override
  Future<ApiPaginatedData<ApiRateModel>> getRating(GetRatingsParams params) async {
    await Future<void>.delayed(_mockDelay);
    final items = _mockRatings;
    return ApiPaginatedData(
      items: items,
      pageInfo: PageInfo(
        currentPage: params.page,
        countPerPage: items.length,
        totalPages: 1,
        lastPage: 1,
        totalItemsCount: items.length,
      ),
    );
  }
}
