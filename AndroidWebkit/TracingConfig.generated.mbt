///|
/// Holds tracing configuration information and predefined settings.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig>
/// java: android.webkit.TracingConfig
pub struct TracingConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TracingConfig with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig with fn from_jobject(obj) {
  TracingConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for TracingConfig with fn static_class_name() {
  Some(b"android/webkit/TracingConfig")
}

///|
pub impl Eq for TracingConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TracingConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TracingConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TracingConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TracingConfig with Eq::{equal, not_equal}

///|
pub extend TracingConfig with Hash::{hash_combine, hash}

///|
pub extend TracingConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for TracingConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TracingConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TracingConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsTracingConfig {
  fn as_tracing_config(Self) -> TracingConfig
}

///|
pub impl IsTracingConfig for TracingConfig with fn as_tracing_config(self) {
  self
}

///|
pub extend TracingConfig with IsTracingConfig::{as_tracing_config}

///|
pub impl @JavaLang.IsObject for TracingConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TracingConfig with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_ALL>
pub const TracingConfig_CATEGORIES_ALL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_ANDROID_WEBVIEW>
pub const TracingConfig_CATEGORIES_ANDROID_WEBVIEW : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_FRAME_VIEWER>
pub const TracingConfig_CATEGORIES_FRAME_VIEWER : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_INPUT_LATENCY>
pub const TracingConfig_CATEGORIES_INPUT_LATENCY : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_JAVASCRIPT_AND_RENDERING>
pub const TracingConfig_CATEGORIES_JAVASCRIPT_AND_RENDERING : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_NONE>
pub const TracingConfig_CATEGORIES_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_RENDERING>
pub const TracingConfig_CATEGORIES_RENDERING : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#CATEGORIES_WEB_DEVELOPER>
pub const TracingConfig_CATEGORIES_WEB_DEVELOPER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#RECORD_CONTINUOUSLY>
pub const TracingConfig_RECORD_CONTINUOUSLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#RECORD_UNTIL_FULL>
pub const TracingConfig_RECORD_UNTIL_FULL : Int32 = 0

///|
let m_tracing_config__custom_included_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig", b"getCustomIncludedCategories", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the list of included custom category patterns for this configuration.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#getCustomIncludedCategories()>
pub fn TracingConfig::custom_included_categories(
  self : TracingConfig,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config__custom_included_categories.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn TracingConfig::custom_included_categories_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config__predefined_categories : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig", b"getPredefinedCategories", b"()I", false,
)

///|
/// Returns a bitmask of the predefined category sets of this configuration.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#getPredefinedCategories()>
pub fn TracingConfig::predefined_categories(
  self : TracingConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config__predefined_categories.invoke_i32_0(self.0)
  value
}

///|
pub fn TracingConfig::predefined_categories_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_tracing_config__tracing_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/TracingConfig", b"getTracingMode", b"()I", false,
)

///|
/// Returns the tracing mode of this configuration.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/webkit/TracingConfig#getTracingMode()>
pub fn TracingConfig::tracing_mode(
  self : TracingConfig,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_tracing_config__tracing_mode.invoke_i32_0(self.0)
  value
}

///|
pub fn TracingConfig::tracing_mode_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] TracingConfig::cast(
  obj : T,
) -> TracingConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
