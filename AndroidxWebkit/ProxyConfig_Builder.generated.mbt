///|
/// ProxyConfig builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder>
/// java: androidx.webkit.ProxyConfig$Builder
pub struct ProxyConfig_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_Builder with fn from_jobject(
  obj,
) {
  ProxyConfig_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProxyConfig_Builder with fn static_class_name() {
  Some(b"androidx/webkit/ProxyConfig$Builder")
}

///|
pub impl Eq for ProxyConfig_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProxyConfig_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProxyConfig_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProxyConfig_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProxyConfig_Builder with Eq::{equal, not_equal}

///|
pub extend ProxyConfig_Builder with Hash::{hash_combine, hash}

///|
pub extend ProxyConfig_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for ProxyConfig_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProxyConfig_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProxyConfig_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxyConfig_Builder {
  fn as_proxy_config_builder(Self) -> ProxyConfig_Builder
}

///|
pub impl IsProxyConfig_Builder for ProxyConfig_Builder with fn as_proxy_config_builder(
  self,
) {
  self
}

///|
pub extend ProxyConfig_Builder with IsProxyConfig_Builder::{
  as_proxy_config_builder,
}

///|
pub impl @JavaLang.IsObject for ProxyConfig_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProxyConfig_Builder with @JavaLang.IsObject::{as_object}

///|
let m_proxy_config_builder__add_bypass_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"addBypassRule", b"(Ljava/lang/String;)Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Adds a new bypass rule that describes URLs that should skip proxy override settings and make a direct connection instead.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#addBypassRule(java.lang.String)>
pub fn ProxyConfig_Builder::add_bypass_rule(
  self : ProxyConfig_Builder,
  bypass_rule : String,
) -> ProxyConfig_Builder {
  let args = m_proxy_config_builder__add_bypass_rule.borrow_args(1)
  args.set_string(0, bypass_rule)
  let value = m_proxy_config_builder__add_bypass_rule.invoke_obj(self.0, args)
  args.drop_locals()
  m_proxy_config_builder__add_bypass_rule.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__add_direct : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"addDirect", b"()Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Adds a proxy rule so URLs are connected to directly instead of using a proxy server.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#addDirect()>
pub fn ProxyConfig_Builder::add_direct(
  self : ProxyConfig_Builder,
) -> ProxyConfig_Builder {
  let value = m_proxy_config_builder__add_direct.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__add_direct_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"addDirect", b"(Ljava/lang/String;)Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Adds a proxy rule so URLs that match the scheme filter are connected to directly instead of using a proxy server.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#addDirect(java.lang.String)>
pub fn ProxyConfig_Builder::add_direct_string(
  self : ProxyConfig_Builder,
  scheme_filter : String,
) -> ProxyConfig_Builder {
  let args = m_proxy_config_builder__add_direct_string.borrow_args(1)
  args.set_string(0, scheme_filter)
  let value = m_proxy_config_builder__add_direct_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_proxy_config_builder__add_direct_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__add_proxy_rule : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"addProxyRule", b"(Ljava/lang/String;)Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Adds a proxy to be used for all URLs.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#addProxyRule(java.lang.String)>
pub fn ProxyConfig_Builder::add_proxy_rule(
  self : ProxyConfig_Builder,
  proxy_url : String,
) -> ProxyConfig_Builder {
  let args = m_proxy_config_builder__add_proxy_rule.borrow_args(1)
  args.set_string(0, proxy_url)
  let value = m_proxy_config_builder__add_proxy_rule.invoke_obj(self.0, args)
  args.drop_locals()
  m_proxy_config_builder__add_proxy_rule.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__add_proxy_rule_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"addProxyRule", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// This does everything that `Builder#addProxyRule(String)` does, but only applies to URLs using `schemeFilter`.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#addProxyRule(java.lang.String,%20java.lang.String)>
pub fn ProxyConfig_Builder::add_proxy_rule_string(
  self : ProxyConfig_Builder,
  proxy_url : String,
  scheme_filter : String,
) -> ProxyConfig_Builder {
  let args = m_proxy_config_builder__add_proxy_rule_string.borrow_args(2)
  args.set_string(0, proxy_url)
  args.set_string(1, scheme_filter)
  let value = m_proxy_config_builder__add_proxy_rule_string.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_proxy_config_builder__add_proxy_rule_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"build", b"()Landroidx/webkit/ProxyConfig;",
  false,
)

///|
/// Builds the current rules into a ProxyConfig object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#build()>
pub fn ProxyConfig_Builder::build(self : ProxyConfig_Builder) -> ProxyConfig {
  let value = m_proxy_config_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__bypass_simple_hostnames : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"bypassSimpleHostnames", b"()Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Hostnames without a period in them (and that are not IP literals) will skip proxy settings and be connected to directly instead.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#bypassSimpleHostnames()>
pub fn ProxyConfig_Builder::bypass_simple_hostnames(
  self : ProxyConfig_Builder,
) -> ProxyConfig_Builder {
  let value = m_proxy_config_builder__bypass_simple_hostnames.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"<init>", b"()V", false,
)

///|
/// Create an empty ProxyConfig Builder.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#Builder()>
pub fn ProxyConfig_Builder::new() -> ProxyConfig_Builder {
  let made = m_proxy_config_builder__new.invoke_new_0()
  match made {
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_config_builder__new_proxy_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"<init>", b"(Landroidx/webkit/ProxyConfig;)V",
  false,
)

///|
/// Create a ProxyConfig Builder from an existing ProxyConfig object.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#Builder(androidx.webkit.ProxyConfig)>
pub fn[T : IsProxyConfig] ProxyConfig_Builder::new_proxy_config(
  proxy_config : T,
) -> ProxyConfig_Builder {
  let made = m_proxy_config_builder__new_proxy_config.invoke_new_obj(
    proxy_config.as_proxy_config().as_jobject(),
  )
  match made {
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_proxy_config_builder__remove_implicit_rules : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"removeImplicitRules", b"()Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// By default, certain hostnames implicitly bypass the proxy if they are link-local IPs, or localhost addresses.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#removeImplicitRules()>
pub fn ProxyConfig_Builder::remove_implicit_rules(
  self : ProxyConfig_Builder,
) -> ProxyConfig_Builder {
  let value = m_proxy_config_builder__remove_implicit_rules.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
let m_proxy_config_builder__set_reverse_bypass_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/ProxyConfig$Builder", b"setReverseBypassEnabled", b"(Z)Landroidx/webkit/ProxyConfig$Builder;",
  false,
)

///|
/// Reverse the bypass list.
/// Docs: <https://developer.android.com/reference/androidx/webkit/ProxyConfig.Builder#setReverseBypassEnabled(boolean)>
pub fn ProxyConfig_Builder::set_reverse_bypass_enabled(
  self : ProxyConfig_Builder,
  reverse_bypass : Bool,
) -> ProxyConfig_Builder {
  let args = m_proxy_config_builder__set_reverse_bypass_enabled.borrow_args(1)
  args.set_bool(0, reverse_bypass)
  let value = m_proxy_config_builder__set_reverse_bypass_enabled.invoke_obj(
    self.0,
    args,
  )
  m_proxy_config_builder__set_reverse_bypass_enabled.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ProxyConfig_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProxyConfig_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ProxyConfig_Builder::cast(
  obj : T,
) -> ProxyConfig_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
