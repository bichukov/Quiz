import 'package:json_annotation/json_annotation.dart';

class InConverter extends JsonConverter<int, String> {
  const InConverter();

  @override
  int fromJson(String json) {
    return int.tryParse(json) ??0;
  }

  @override
  String toJson(int object) {
    return object.toString();
  }

}