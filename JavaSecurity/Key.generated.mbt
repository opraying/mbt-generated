///|
/// Docs: <https://developer.android.com/reference/java/security/Key>
/// java: java.security.Key
pub struct Key(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Key with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Key with fn from_jobject(obj) {
  Key(obj)
}

///|
pub impl @JniRuntime.JavaObject for Key with fn static_class_name() {
  Some(b"java/security/Key")
}

///|
pub impl Eq for Key with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Key with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Key with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Key with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Key with Eq::{equal, not_equal}

///|
pub extend Key with Hash::{hash_combine, hash}

///|
pub extend Key with Show::{output, to_string}

///|
pub impl @debug.Debug for Key with fn to_repr(self) {
  @debug.Repr::opaque_("Key", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Key with @debug.Debug::{to_repr}

///|
pub(open) trait IsKey {
  fn as_key(Self) -> Key
}

///|
pub impl IsKey for Key with fn as_key(self) {
  self
}

///|
pub extend Key with IsKey::{as_key}

///|
pub fn Key::as_serializable(self : Key) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Key::as_object(self : Key) -> @JniRuntime.JObject {
  self.0
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#serialVersionUID>
pub const Key_serialVersionUID : Int64 = 6603384152749567654L

///|
let m_key__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Key", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getAlgorithm()>
pub fn Key::algorithm(self : Key) -> String? {
  let value = m_key__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_key__encoded : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Key", b"getEncoded", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getEncoded()>
pub fn Key::encoded(self : Key) -> @JniRuntime.JByteArray? {
  let value = m_key__encoded.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_key__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Key", b"getFormat", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getFormat()>
pub fn Key::format(self : Key) -> String? {
  let value = m_key__format.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Key::cast(obj : T) -> Key? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.Key`.
pub fn Key::implement(
  algorithm? : () -> String? raise?,
  format? : () -> String? raise?,
  encoded? : () -> @JniRuntime.JByteArray? raise?,
) -> Key raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/Key"], (__sig, _args) => {
    if __sig == "getAlgorithm()Ljava/lang/String;" {
      match algorithm {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__s) => @JniRuntime.jstring(__s)
          }
      }
    } else if __sig == "getFormat()Ljava/lang/String;" {
      match format {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__s) => @JniRuntime.jstring(__s)
          }
      }
    } else if __sig == "getEncoded()[B" {
      match encoded {
        None => None
        Some(__cb) =>
          match __cb() {
            None => None
            Some(__v) => Some(__v.as_jobject())
          }
      }
    } else {
      None
    }
  })
  Key::from_jobject(__proxy)
}
