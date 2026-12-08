///|
/// Docs: <https://developer.android.com/reference/java/net/ProtocolFamily>
/// java: java.net.ProtocolFamily
pub struct ProtocolFamily(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProtocolFamily with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProtocolFamily with fn from_jobject(obj) {
  ProtocolFamily(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProtocolFamily with fn static_class_name() {
  Some(b"java/net/ProtocolFamily")
}

///|
pub impl Eq for ProtocolFamily with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProtocolFamily with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProtocolFamily with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProtocolFamily with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProtocolFamily with Eq::{equal, not_equal}

///|
pub extend ProtocolFamily with Hash::{hash_combine, hash}

///|
pub extend ProtocolFamily with Show::{output, to_string}

///|
pub impl @debug.Debug for ProtocolFamily with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProtocolFamily",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProtocolFamily with @debug.Debug::{to_repr}

///|
pub(open) trait IsProtocolFamily {
  fn as_protocol_family(Self) -> ProtocolFamily
}

///|
pub impl IsProtocolFamily for ProtocolFamily with fn as_protocol_family(self) {
  self
}

///|
pub extend ProtocolFamily with IsProtocolFamily::{as_protocol_family}

///|
pub impl @JavaLang.IsObject for ProtocolFamily with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProtocolFamily with @JavaLang.IsObject::{as_object}

///|
let m_protocol_family__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/net/ProtocolFamily", b"name", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/net/ProtocolFamily#name()>
pub fn ProtocolFamily::name(self : ProtocolFamily) -> String? {
  let value = m_protocol_family__name.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProtocolFamily::cast(
  obj : T,
) -> ProtocolFamily? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.net.ProtocolFamily.name`.
pub fn ProtocolFamily::implement(
  name : () -> String? raise?,
) -> ProtocolFamily raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/net/ProtocolFamily"], (
    __sig,
    _args,
  ) => {
    if __sig == "name()Ljava/lang/String;" {
      match name() {
        None => None
        Some(__s) => @JniRuntime.jstring(__s)
      }
    } else {
      None
    }
  })
  ProtocolFamily::from_jobject(__proxy)
}
