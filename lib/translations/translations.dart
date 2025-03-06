import 'package:get/get.dart';
import 'en_US.dart';
import 'es_ES.dart';

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'es_ES': esES,
      };
}