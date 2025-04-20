import 'package:bzabcflutter/app/core/base/base_controller.dart';
import 'package:bzabcflutter/app/data/model/subscription/subscriptions_enrollments_response.dart';
import 'package:get/get.dart';

class EnrollmentsChooseStudentsController extends BaseController {
  final List<Assigned> students = Get.arguments['students'];
  final SubscriptionEnrollmentResponse subscription =
      Get.arguments['subscription'];
  RxSet<int> manuallyChoosedStudentsIds =
      (Get.arguments['manuallyChoosedStudentsIds'] as Set<int>).obs;
  final RxSet<int> _assignedStudentsIds =
      (Get.arguments['assignedStudentsIds'] as Set<int>).obs;

  final isModifired = false.obs;

  int get allowedStudents => subscription.allowedStudents ?? 0;
  int get choosedStudentsCount {
    final result = _assignedStudentsIds.toSet();
    result.addAll(manuallyChoosedStudentsIds.toSet());
    return result.length;
  }

  int get remainStudents => allowedStudents - choosedStudentsCount;

   @override
  void onHidden() {
  }

  @override
  void onInit() {
    super.onInit();
    showBaseWidgets.value = false;
  }

  bool isAssignedStudent(int id) {
    return _assignedStudentsIds.contains(id) ||
        manuallyChoosedStudentsIds.contains(id);
  }

  void studentSelected(int studentId) {
    if (_assignedStudentsIds.contains(studentId)) return;

    if (!manuallyChoosedStudentsIds.contains(studentId) && remainStudents > 0) {
      manuallyChoosedStudentsIds.add(studentId);
      isModifired.value = true;
    } else {
      manuallyChoosedStudentsIds.remove(studentId);
      isModifired.value = true;
    }
  }

  @override
  void onClose() {
    isModifired.close();
    manuallyChoosedStudentsIds.close();

    super.onClose();
  }
}
