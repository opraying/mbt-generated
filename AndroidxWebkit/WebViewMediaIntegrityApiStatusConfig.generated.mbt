///|
/// Configuration to set API enablement status for site origins through override rules.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig>
/// java: androidx.webkit.WebViewMediaIntegrityApiStatusConfig
pub struct WebViewMediaIntegrityApiStatusConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig with fn from_jobject(
  obj,
) {
  WebViewMediaIntegrityApiStatusConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig with fn static_class_name() {
  Some(b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig")
}

///|
pub impl Eq for WebViewMediaIntegrityApiStatusConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewMediaIntegrityApiStatusConfig with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewMediaIntegrityApiStatusConfig with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with Eq::{equal, not_equal}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with Hash::{hash_combine, hash}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewMediaIntegrityApiStatusConfig with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewMediaIntegrityApiStatusConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewMediaIntegrityApiStatusConfig {
  fn as_web_view_media_integrity_api_status_config(Self) -> WebViewMediaIntegrityApiStatusConfig
}

///|
pub impl IsWebViewMediaIntegrityApiStatusConfig for WebViewMediaIntegrityApiStatusConfig with fn as_web_view_media_integrity_api_status_config(
  self,
) {
  self
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with IsWebViewMediaIntegrityApiStatusConfig::{
  as_web_view_media_integrity_api_status_config,
}

///|
pub impl @JavaLang.IsObject for WebViewMediaIntegrityApiStatusConfig with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#WEBVIEW_MEDIA_INTEGRITY_API_DISABLED>
pub const WebViewMediaIntegrityApiStatusConfig_WEBVIEW_MEDIA_INTEGRITY_API_DISABLED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#WEBVIEW_MEDIA_INTEGRITY_API_ENABLED>
pub const WebViewMediaIntegrityApiStatusConfig_WEBVIEW_MEDIA_INTEGRITY_API_ENABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#WEBVIEW_MEDIA_INTEGRITY_API_ENABLED_WITHOUT_APP_IDENTITY>
pub const WebViewMediaIntegrityApiStatusConfig_WEBVIEW_MEDIA_INTEGRITY_API_ENABLED_WITHOUT_APP_IDENTITY : Int32 = 1

///|
let m_web_view_media_integrity_api_status_config__default_status : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig", b"getDefaultStatus", b"()I",
  false,
)

///|
/// Returns the default value for origins that don't match any override rules.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#getDefaultStatus()>
pub fn WebViewMediaIntegrityApiStatusConfig::default_status(
  self : WebViewMediaIntegrityApiStatusConfig,
) -> Int32 {
  let value = m_web_view_media_integrity_api_status_config__default_status.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_web_view_media_integrity_api_status_config__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig", b"<init>", b"(Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#WebViewMediaIntegrityApiStatusConfig(androidx.webkit.WebViewMediaIntegrityApiStatusConfig.Builder)>
pub fn[T : IsWebViewMediaIntegrityApiStatusConfig_Builder] WebViewMediaIntegrityApiStatusConfig::new(
  builder : T,
) -> WebViewMediaIntegrityApiStatusConfig {
  let made = m_web_view_media_integrity_api_status_config__new.invoke_new_obj(
    builder.as_web_view_media_integrity_api_status_config_builder().as_jobject(),
  )
  match made {
    Some(obj) => WebViewMediaIntegrityApiStatusConfig::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_web_view_media_integrity_api_status_config__override_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig", b"getOverrideRules", b"()Ljava/util/Map;",
  false,
)

///|
/// Get the explicitly set override rules.
/// signature: ()Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig#getOverrideRules()>
pub fn WebViewMediaIntegrityApiStatusConfig::override_rules(
  self : WebViewMediaIntegrityApiStatusConfig,
) -> @JavaUtil.Map[@JavaLang.JString, @JavaLang.Integer] {
  let value = m_web_view_media_integrity_api_status_config__override_rules.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewMediaIntegrityApiStatusConfig::cast(
  obj : T,
) -> WebViewMediaIntegrityApiStatusConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
