import 'dart:js_interop';

const _key = 'mateblue.cookie-preferences.v1';

@JS('window.localStorage.getItem')
external JSString? _getItem(JSString key);

@JS('window.localStorage.setItem')
external void _setItem(JSString key, JSString value);

String? readCookiePreference() {
  try {
    return _getItem(_key.toJS)?.toDart;
  } catch (_) {
    return null;
  }
}

void writeCookiePreference(String value) {
  try {
    _setItem(_key.toJS, value.toJS);
  } catch (_) {
    // The choice is still kept for the current page when storage is blocked.
  }
}
