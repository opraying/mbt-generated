///|
/// A convenience class for accessing the user and default proxy settings.
/// Docs: <https://developer.android.com/reference/android/net/Proxy>
/// java: android.net.Proxy
pub struct Proxy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Proxy with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Proxy with fn from_jobject(obj) {
  Proxy(obj)
}

///|
pub impl @JniRuntime.JavaObject for Proxy with fn static_class_name() {
  Some(b"android/net/Proxy")
}

///|
pub impl Eq for Proxy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Proxy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Proxy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Proxy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Proxy with Eq::{equal, not_equal}

///|
pub extend Proxy with Hash::{hash_combine, hash}

///|
pub extend Proxy with Show::{output, to_string}

///|
pub impl @debug.Debug for Proxy with fn to_repr(self) {
  @debug.Repr::opaque_("Proxy", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Proxy with @debug.Debug::{to_repr}

///|
pub(open) trait IsProxy {
  fn as_proxy(Self) -> Proxy
}

///|
pub impl IsProxy for Proxy with fn as_proxy(self) {
  self
}

///|
pub extend Proxy with IsProxy::{as_proxy}

///|
pub impl @JavaLang.IsObject for Proxy with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Proxy with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/net/Proxy#PROXY_CHANGE_ACTION>
pub const Proxy_PROXY_CHANGE_ACTION : String = "android.intent.action.PROXY_CHANGE"

///|
let m_proxy__default_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Proxy", b"getDefaultHost", b"()Ljava/lang/String;", true,
)

///|
/// Return the default proxy host specified by the carrier.
/// Docs: <https://developer.android.com/reference/android/net/Proxy#getDefaultHost()>
pub fn Proxy::default_host() -> String? {
  let value = m_proxy__default_host.invoke_static_string_0()
  value
}

///|
let m_proxy__default_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Proxy", b"getDefaultPort", b"()I", true,
)

///|
/// Return the default proxy port specified by the carrier.
/// Docs: <https://developer.android.com/reference/android/net/Proxy#getDefaultPort()>
pub fn Proxy::default_port() -> Int32 {
  let value = m_proxy__default_port.invoke_static_i32_0()
  value
}

///|
let m_proxy__get_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Proxy", b"getHost", b"(Landroid/content/Context;)Ljava/lang/String;",
  true,
)

///|
/// Return the proxy host set by the user.
/// Docs: <https://developer.android.com/reference/android/net/Proxy#getHost(android.content.Context)>
pub fn Proxy::get_host(ctx : @JniRuntime.JObject) -> String? {
  let value = m_proxy__get_host.invoke_static_string_obj(ctx.as_jobject())
  value
}

///|
let m_proxy__get_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Proxy", b"getPort", b"(Landroid/content/Context;)I", true,
)

///|
/// Return the proxy port set by the user.
/// Docs: <https://developer.android.com/reference/android/net/Proxy#getPort(android.content.Context)>
pub fn Proxy::get_port(ctx : @JniRuntime.JObject) -> Int32 {
  let value = m_proxy__get_port.invoke_static_i32_obj(ctx.as_jobject())
  value
}

///|
let m_proxy__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/Proxy", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/Proxy#Proxy()>
pub fn Proxy::new() -> Proxy {
  let made = m_proxy__new.invoke_new_0()
  match made {
    Some(obj) => Proxy::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Proxy::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Proxy::cast(obj : T) -> Proxy? {
  @JniRuntime.cast(obj.as_jobject())
}
