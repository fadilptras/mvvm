import 'package:get/get.dart';
import 'package:flutter_mvvm/domain/usecases/movie_recommendations_usecase.dart';
import 'package:flutter_mvvm/domain/models/movie_detail_result_model.dart';

// ── [L5 · VIEWMODEL DETAIL] ─────────────────────────────────────
// Otak halaman detail. onInit() otomatis jalan begitu halaman dibuka.
class MovieDetailController extends GetxController {
  final MovieRecommendationsUsecase _useCase;

  MovieDetailController({required MovieRecommendationsUsecase useCase}) : _useCase = useCase;

  // Rxn<T> = state yang BOLEH null (data belum ada saat awal).
  var isLoading = false.obs;
  var data = Rxn<MovieDetailResult>();
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();

    // Argumen dikirim dari halaman sebelumnya lewat Get.toNamed(..., arguments:).
    // Bisa berupa Map {'id': ...} atau langsung String.
    final args = Get.arguments;

    String imdbID = (args is Map) ? args['id'] : args;

    loadData(imdbID);
  }

  void loadData(String id) async {
    try {
      isLoading(true);

      final result = await _useCase.execute(id);

      data.value = result;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading(false);
    }
  }
}
