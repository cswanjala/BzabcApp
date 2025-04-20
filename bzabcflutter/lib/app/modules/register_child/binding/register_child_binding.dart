import 'package:bzabcflutter/app/modules/register_child/controllers/register_child_controller.dart';
import 'package:bzabcflutter/app/modules/register_parent/controllers/register_parent_controller.dart';
import 'package:bzabcflutter/app/modules/register_transitions/views/register_transitions.dart';
import 'package:get/instance_manager.dart';

class RegisterChildBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterChildController>(() => RegisterChildController());
    Get.lazyPut<RegisterParentController>(() => RegisterParentController());
    Get.lazyPut<RegisterTransitions>(() => RegisterTransitions());
  }
}
