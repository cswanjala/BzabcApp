import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/modules/summary/model/quiz_summary_data.dart';

import 'package:bzabcflutter/app/data/local/db/assetcache.dart';

class SummaryController extends BaseController {
  final QuizSummaryData quizSummaryData;

  /// Constructor must parse its data and make a list of
  /// assets to be loaded.
  SummaryController(this.quizSummaryData);

  Future loadAssets(AssetCache assetCache) async {
<<<<<<< HEAD
    //
=======
    // : implement loadAssets
>>>>>>> review
    throw UnimplementedError();
  }

   @override
  void onHidden() {
  }
}
