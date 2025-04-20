import 'package:bzabcflutter/app/core/base/base_controller.dart';

class DownloadsController extends BaseController {

   @override
  void onHidden() {
  }
  
  @override
  void onInit() {
    showBaseWidgets.value = false;
    super.onInit();
  }

}
