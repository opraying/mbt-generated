///|
/// Class that holds a scheme filter and a proxy URL.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyRule>
/// java: androidx.webkit.ProxyConfig$ProxyRule
pub struct ProxyConfig_ProxyRule(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyRule with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyRule with fn from_jobject(
  obj,
) {
  ProxyConfig_ProxyRule(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_ProxyRule with fn static_class_name() {
  Some(b"androidx/webkit/ProxyConfig$ProxyRule")
}

///|
pub impl Eq for ProxyConfig_ProxyRule with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyConfig_ProxyRule with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyConfig_ProxyRule with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyConfig_ProxyRule with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyConfig_ProxyRule with Eq::{equal, not_equal}

///|
pub extend ProxyConfig_ProxyRule with Hash::{hash_combine, hash}

///|
pub extend ProxyConfig_ProxyRule with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyConfig_ProxyRule with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyConfig_ProxyRule",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxyConfig_ProxyRule with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyConfig_ProxyRule {
  fn as_proxy_config_proxy_rule(Self) -> ProxyConfig_ProxyRule
}

///|
pub impl IsProxyConfig_ProxyRule for ProxyConfig_ProxyRule with fn as_proxy_config_proxy_rule(
  self,
) {
  self
}

///|
pub extend ProxyConfig_ProxyRule with IsProxyConfig_ProxyRule::{
  as_proxy_config_proxy_rule,
}

///|
pub impl @JavaLang.IsObject for ProxyConfig_ProxyRule with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyConfig_ProxyRule with @JavaLang.IsObject::{as_object}

///|
let m_proxy_config_proxy_rule__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$ProxyRule", b"<init>", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyRule#ProxyRule(java.lang.String)>
pub fn ProxyConfig_ProxyRule::new(url : String) -> ProxyConfig_ProxyRule {
  let args = m_proxy_config_proxy_rule__new.borrow_args(1)
  args.set_string(0, url)
  let made = m_proxy_config_proxy_rule__new.invoke_new(args)
  args.drop_locals()
  m_proxy_config_proxy_rule__new.release_args()
  match made {
    Some(obj) => ProxyConfig_ProxyRule::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_ProxyRule::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_config_proxy_rule__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$ProxyRule", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyRule#ProxyRule(java.lang.String,%20java.lang.String)>
pub fn ProxyConfig_ProxyRule::new_string(
  scheme_filter : String,
  url : String,
) -> ProxyConfig_ProxyRule {
  let args = m_proxy_config_proxy_rule__new_string.borrow_args(2)
  args.set_string(0, scheme_filter)
  args.set_string(1, url)
  let made = m_proxy_config_proxy_rule__new_string.invoke_new(args)
  args.drop_locals()
  m_proxy_config_proxy_rule__new_string.release_args()
  match made {
    Some(obj) => ProxyConfig_ProxyRule::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_ProxyRule::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_config_proxy_rule__scheme_filter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$ProxyRule", b"getSchemeFilter", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the `String` that represents the scheme filter for this object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyRule#getSchemeFilter()>
pub fn ProxyConfig_ProxyRule::scheme_filter(
  self : ProxyConfig_ProxyRule,
) -> String {
  let value = m_proxy_config_proxy_rule__scheme_filter.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_proxy_config_proxy_rule__url : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$ProxyRule", b"getUrl", b"()Ljava/lang/String;", false,
)

///|
/// Returns the `String` that represents the proxy URL for this object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.ProxyRule#getUrl()>
pub fn ProxyConfig_ProxyRule::url(self : ProxyConfig_ProxyRule) -> String {
  let value = m_proxy_config_proxy_rule__url.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyConfig_ProxyRule::cast(
  obj : T,
) -> ProxyConfig_ProxyRule? {
  @JniRuntime.cast(obj.as_jobject())
}
