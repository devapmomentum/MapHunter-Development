/// Implementación no-web: Hubmy solo embebe la versión web de la app.
class HubmyBridge {
  HubmyBridge._();

  static String? sessionGet(String key) => null;
  static void sessionSet(String key, String value) {}
  static void sessionRemove(String key) {}

  static bool get isInsideHubmy => false;

  static void notifyReady() {}

  static void navigate(String url) {}
}
