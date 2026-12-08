///|
/// Builds a `WebViewMediaIntegrityApiStatusConfig` having a default API status and a map of origin pattern rules to their respective API status.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig.Builder>
/// java: androidx.webkit.WebViewMediaIntegrityApiStatusConfig$Builder
pub struct WebViewMediaIntegrityApiStatusConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig_Builder with fn from_jobject(
  obj,
) {
  WebViewMediaIntegrityApiStatusConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewMediaIntegrityApiStatusConfig_Builder with fn static_class_name() {
  Some(b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder")
}

///|
pub impl Eq for WebViewMediaIntegrityApiStatusConfig_Builder with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewMediaIntegrityApiStatusConfig_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewMediaIntegrityApiStatusConfig_Builder with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with Eq::{
  equal,
  not_equal,
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with Hash::{
  hash_combine,
  hash,
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for WebViewMediaIntegrityApiStatusConfig_Builder with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewMediaIntegrityApiStatusConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsWebViewMediaIntegrityApiStatusConfig_Builder {
  fn as_web_view_media_integrity_api_status_config_builder(Self) -> WebViewMediaIntegrityApiStatusConfig_Builder
}

///|
pub impl IsWebViewMediaIntegrityApiStatusConfig_Builder for WebViewMediaIntegrityApiStatusConfig_Builder with fn as_web_view_media_integrity_api_status_config_builder(
  self,
) {
  self
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with IsWebViewMediaIntegrityApiStatusConfig_Builder::{
  as_web_view_media_integrity_api_status_config_builder,
}

///|
pub impl @JavaLang.IsObject for WebViewMediaIntegrityApiStatusConfig_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewMediaIntegrityApiStatusConfig_Builder with @JavaLang.IsObject::{
  as_object,
}

///|
let m_web_view_media_integrity_api_status_config_builder__add_override_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder", b"addOverrideRule",
  b"(Ljava/lang/String;I)Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder;",
  false,
)

///|
/// Add an override rule to set a specific API status for origin sites matching the origin pattern stated in the rule.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig.Builder#addOverrideRule(java.lang.String,%20int)>
pub fn WebViewMediaIntegrityApiStatusConfig_Builder::add_override_rule(
  self : WebViewMediaIntegrityApiStatusConfig_Builder,
  origin_pattern : String,
  permission : Int32,
) -> WebViewMediaIntegrityApiStatusConfig_Builder {
  let args = m_web_view_media_integrity_api_status_config_builder__add_override_rule.borrow_args(
    2,
  )
  args.set_string(0, origin_pattern)
  args.set_i32(1, permission)
  let value = m_web_view_media_integrity_api_status_config_builder__add_override_rule.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_web_view_media_integrity_api_status_config_builder__add_override_rule.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(obj)
  }
}

///|
let m_web_view_media_integrity_api_status_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder", b"build", b"()Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig;",
  false,
)

///|
/// Build the config.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig.Builder#build()>
pub fn WebViewMediaIntegrityApiStatusConfig_Builder::build(
  self : WebViewMediaIntegrityApiStatusConfig_Builder,
) -> WebViewMediaIntegrityApiStatusConfig {
  let value = m_web_view_media_integrity_api_status_config_builder__build.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WebViewMediaIntegrityApiStatusConfig::from_jobject(obj)
  }
}

///|
let m_web_view_media_integrity_api_status_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder", b"<init>", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig.Builder#Builder(int)>
pub fn WebViewMediaIntegrityApiStatusConfig_Builder::new(
  default_status : Int32,
) -> WebViewMediaIntegrityApiStatusConfig_Builder {
  let made = m_web_view_media_integrity_api_status_config_builder__new.invoke_new_i32(
    default_status,
  )
  match made {
    Some(obj) => WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_web_view_media_integrity_api_status_config_builder__set_override_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder", b"setOverrideRules",
  b"(Ljava/util/Map;)Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder;",
  false,
)

///|
/// Set all required override rules at once using a map of origin patterns to desired API statuses.
/// signature: (Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;)Landroidx/webkit/WebViewMediaIntegrityApiStatusConfig$Builder;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewMediaIntegrityApiStatusConfig.Builder#setOverrideRules(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] WebViewMediaIntegrityApiStatusConfig_Builder::set_override_rules(
  self : WebViewMediaIntegrityApiStatusConfig_Builder,
  override_rules : T,
) -> WebViewMediaIntegrityApiStatusConfig_Builder {
  let value = m_web_view_media_integrity_api_status_config_builder__set_override_rules.invoke_obj_obj(
    self.0,
    override_rules.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => WebViewMediaIntegrityApiStatusConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WebViewMediaIntegrityApiStatusConfig_Builder::cast(
  obj : T,
) -> WebViewMediaIntegrityApiStatusConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
