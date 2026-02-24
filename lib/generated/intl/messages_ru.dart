// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  static String m0(index, count) => "Вопрос ${index}/${count}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "auth": MessageLookupByLibrary.simpleMessage("Авторизация"),
    "categories": MessageLookupByLibrary.simpleMessage("Категории"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "main_screen": MessageLookupByLibrary.simpleMessage("Главная"),
    "my_text": MessageLookupByLibrary.simpleMessage("Такой та текст"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "profile": MessageLookupByLibrary.simpleMessage("Профиль"),
    "questins_number": m0,
    "quiz": MessageLookupByLibrary.simpleMessage("Викторина"),
    "registr": MessageLookupByLibrary.simpleMessage("Зарегистрироваться"),
    "registr_2": MessageLookupByLibrary.simpleMessage("Регистрация"),
    "registration": MessageLookupByLibrary.simpleMessage("Регистрация"),
    "sign_in": MessageLookupByLibrary.simpleMessage("Войти"),
    "sign_in_message": MessageLookupByLibrary.simpleMessage(
      "Для авторизации введите почту и пароль",
    ),
    "sign_out": MessageLookupByLibrary.simpleMessage("Выйти"),
    "start": MessageLookupByLibrary.simpleMessage("Начать"),
  };
}
