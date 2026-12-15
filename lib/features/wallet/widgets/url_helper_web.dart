import 'dart:js_interop';

/// Opens [url] in a new browser tab using a direct synchronous JS call.
///
/// This is the only method that reliably works on iOS Safari:
/// - url_launcher uses window.open() **after** async operations (canLaunchUrl),
///   which causes Safari to lose the user-gesture context and silently block
///   the popup.
/// - Calling window.open() here directly, with no awaits before it, ensures
///   it runs synchronously within the user's tap gesture → Safari allows it.
void openUrlInNewTab(String url) {
  _openWindow(url, '_blank');
}

@JS('window.open')
external JSAny? _openWindow(String url, String target);
