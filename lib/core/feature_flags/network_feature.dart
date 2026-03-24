/// Feature flags that control network behaviour.
enum NetworkFeature {
  /// Logs full request/response payloads via [VerboseNetworkInterceptor].
  /// Keep disabled by default — payloads may contain sensitive data.
  verboseLogging,
}
