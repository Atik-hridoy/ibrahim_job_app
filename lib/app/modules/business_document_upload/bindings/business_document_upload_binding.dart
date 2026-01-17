import 'package:get/get.dart';
import '../controllers/business_document_upload_controller.dart';

class BusinessDocumentUploadBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(BusinessDocumentUploadController());
  }
}
