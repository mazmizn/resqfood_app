import 'package:flutter/material.dart';

import 'app_localizations.dart';
import 'language_storage.dart';

class LanguageController extends ChangeNotifier {
  LanguageController({LanguageStorage? storage})
    : _storage = storage ?? LanguageStorage();

  final LanguageStorage _storage;
  AppLanguage _language = AppLanguage.indonesian;
  bool _isReady = false;
  bool _hasSavedLanguage = false;

  AppLanguage get language => _language;
  Locale get locale => _language.locale;
  bool get isReady => _isReady;
  bool get hasSavedLanguage => _hasSavedLanguage;

  Future<void> load() async {
    final savedLanguage = await _storage.readLanguage();
    if (savedLanguage != null) {
      _language = savedLanguage;
      _hasSavedLanguage = true;
    }
    _isReady = true;
    notifyListeners();
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (_language == language && _hasSavedLanguage) return;
    _language = language;
    _hasSavedLanguage = true;
    notifyListeners();
    await _storage.saveLanguage(language);
  }
}

class LanguageScope extends StatefulWidget {
  const LanguageScope({required this.child, super.key});

  final Widget child;

  static LanguageController of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_LanguageInherited>();
    assert(scope != null, 'LanguageScope is missing above this context.');
    return scope!.controller;
  }

  @override
  State<LanguageScope> createState() => _LanguageScopeState();
}

class _LanguageScopeState extends State<LanguageScope> {
  late final LanguageController controller = LanguageController()..load();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _LanguageInherited(controller: controller, child: widget.child);
  }
}

class _LanguageInherited extends InheritedNotifier<LanguageController> {
  const _LanguageInherited({required this.controller, required super.child})
    : super(notifier: controller);

  final LanguageController controller;
}
