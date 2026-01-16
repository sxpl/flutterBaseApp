// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Pump News`
  String get s_app_name {
    return Intl.message('Pump News', name: 's_app_name', desc: '', args: []);
  }

  /// `Profile`
  String get s_profile_title {
    return Intl.message('Profile', name: 's_profile_title', desc: '', args: []);
  }

  /// `Language Settings`
  String get s_language_settings {
    return Intl.message(
      'Language Settings',
      name: 's_language_settings',
      desc: '',
      args: [],
    );
  }

  /// `Select Language`
  String get s_select_language {
    return Intl.message(
      'Select Language',
      name: 's_select_language',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get s_language_english {
    return Intl.message(
      'English',
      name: 's_language_english',
      desc: '',
      args: [],
    );
  }

  /// `简体中文`
  String get s_language_chinese_simplified {
    return Intl.message(
      '简体中文',
      name: 's_language_chinese_simplified',
      desc: '',
      args: [],
    );
  }

  /// `繁體中文`
  String get s_language_chinese_traditional {
    return Intl.message(
      '繁體中文',
      name: 's_language_chinese_traditional',
      desc: '',
      args: [],
    );
  }

  /// `Current Language`
  String get s_current_language {
    return Intl.message(
      'Current Language',
      name: 's_current_language',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get s_home {
    return Intl.message('Home', name: 's_home', desc: '', args: []);
  }

  /// `Discover`
  String get s_discover {
    return Intl.message('Discover', name: 's_discover', desc: '', args: []);
  }

  /// `Message`
  String get s_message {
    return Intl.message('Message', name: 's_message', desc: '', args: []);
  }

  /// `Profile`
  String get s_mine {
    return Intl.message('Profile', name: 's_mine', desc: '', args: []);
  }

  /// `Home Content`
  String get s_home_content {
    return Intl.message(
      'Home Content',
      name: 's_home_content',
      desc: '',
      args: [],
    );
  }

  /// `Discover Content`
  String get s_discover_content {
    return Intl.message(
      'Discover Content',
      name: 's_discover_content',
      desc: '',
      args: [],
    );
  }

  /// `Message Content`
  String get s_message_content {
    return Intl.message(
      'Message Content',
      name: 's_message_content',
      desc: '',
      args: [],
    );
  }

  /// `Profile Content`
  String get s_profile_content {
    return Intl.message(
      'Profile Content',
      name: 's_profile_content',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get s_username {
    return Intl.message('Username', name: 's_username', desc: '', args: []);
  }

  /// `Welcome`
  String get s_welcome_message {
    return Intl.message(
      'Welcome',
      name: 's_welcome_message',
      desc: '',
      args: [],
    );
  }

  /// `Loading...`
  String get s_loading {
    return Intl.message('Loading...', name: 's_loading', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'CN'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'TW'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
