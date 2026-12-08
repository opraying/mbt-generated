///|
/// Config for `ProxyController#setProxyOverride(ProxyConfig, Executor, Runnable)`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig>
/// java: androidx.webkit.ProxyConfig
pub struct ProxyConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyConfig with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig with fn from_jobject(obj) {
  ProxyConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig with fn static_class_name() {
  Some(b"androidx/webkit/ProxyConfig")
}

///|
pub impl Eq for ProxyConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyConfig with Eq::{equal, not_equal}

///|
pub extend ProxyConfig with Hash::{hash_combine, hash}

///|
pub extend ProxyConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyConfig with fn to_repr(self) {
  @debug.Repr::opaque_("ProxyConfig", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend ProxyConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyConfig {
  fn as_proxy_config(Self) -> ProxyConfig
}

///|
pub impl IsProxyConfig for ProxyConfig with fn as_proxy_config(self) {
  self
}

///|
pub extend ProxyConfig with IsProxyConfig::{as_proxy_config}

///|
pub impl @JavaLang.IsObject for ProxyConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyConfig with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#MATCH_ALL_SCHEMES>
pub const ProxyConfig_MATCH_ALL_SCHEMES : String = "*"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#MATCH_HTTP>
pub const ProxyConfig_MATCH_HTTP : String = "http"

///|
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#MATCH_HTTPS>
pub const ProxyConfig_MATCH_HTTPS : String = "https"

///|
let m_proxy_config__bypass_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig", b"getBypassRules", b"()Ljava/util/List;", false,
)

///|
/// Returns the current list that holds the bypass rules represented by this object.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#getBypassRules()>
pub fn ProxyConfig::bypass_rules(
  self : ProxyConfig,
) -> @JavaUtil.List[@JavaLang.JString] {
  let value = m_proxy_config__bypass_rules.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_proxy_config__is_reverse_bypass_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig", b"isReverseBypassEnabled", b"()Z", false,
)

///|
/// Returns `true` if reverse bypass is enabled.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#isReverseBypassEnabled()>
pub fn ProxyConfig::is_reverse_bypass_enabled(self : ProxyConfig) -> Bool {
  let value = m_proxy_config__is_reverse_bypass_enabled.invoke_bool_0(self.0)
  value
}

///|
let m_proxy_config__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig", b"<init>", b"(Ljava/util/List;Ljava/util/List;Z)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/webkit/ProxyConfig$ProxyRule;>;Ljava/util/List<Ljava/lang/String;>;Z)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#ProxyConfig(java.util.List,%20java.util.List,%20boolean)>
pub fn[T0 : @JavaUtil.IsList, T1 : @JavaUtil.IsList] ProxyConfig::new(
  proxy_rules : T0,
  bypass_rules : T1,
  reverse_bypass : Bool,
) -> ProxyConfig {
  let args = m_proxy_config__new.borrow_args(3)
  let held0 = proxy_rules.as_list().as_jobject()
  args.set_obj(0, held0)
  let held1 = bypass_rules.as_list().as_jobject()
  args.set_obj(1, held1)
  args.set_bool(2, reverse_bypass)
  let made = m_proxy_config__new.invoke_new(args)
  m_proxy_config__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ProxyConfig::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyConfig::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_config__proxy_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig", b"getProxyRules", b"()Ljava/util/List;", false,
)

///|
/// Returns the current list of proxy rules.
/// signature: ()Ljava/util/List<Landroidx/webkit/ProxyConfig$ProxyRule;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig#getProxyRules()>
pub fn ProxyConfig::proxy_rules(
  self : ProxyConfig,
) -> @JavaUtil.List[ProxyConfig_ProxyRule] {
  let value = m_proxy_config__proxy_rules.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyConfig::cast(obj : T) -> ProxyConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
