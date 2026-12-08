///|
/// Docs: <https://developer.android.com/reference/java/security/PublicKey>
/// java: java.security.PublicKey
pub struct PublicKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PublicKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PublicKey with fn from_jobject(obj) {
  PublicKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for PublicKey with fn static_class_name() {
  Some(b"java/security/PublicKey")
}

///|
pub impl Eq for PublicKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PublicKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PublicKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PublicKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PublicKey with Eq::{equal, not_equal}

///|
pub extend PublicKey with Hash::{hash_combine, hash}

///|
pub extend PublicKey with Show::{output, to_string}

///|
pub impl @debug.Debug for PublicKey with fn to_repr(self) {
  @debug.Repr::opaque_("PublicKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PublicKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsPublicKey {
  fn as_public_key(Self) -> PublicKey
}

///|
pub impl IsPublicKey for PublicKey with fn as_public_key(self) {
  self
}

///|
pub extend PublicKey with IsPublicKey::{as_public_key}

///|
pub fn PublicKey::as_serializable(self : PublicKey) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PublicKey::as_object(self : PublicKey) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKey for PublicKey with fn as_key(self) {
  Key::from_jobject(self.0)
}

///|
pub extend PublicKey with IsKey::{as_key}

///|
/// Docs: <https://developer.android.com/reference/java/security/PublicKey#serialVersionUID>
pub const PublicKey_serialVersionUID : Int64 = 7187392471159151072L

///|
pub fn[T : @JniRuntime.JavaObject] PublicKey::cast(obj : T) -> PublicKey? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getAlgorithm()>
pub fn PublicKey::algorithm(self : PublicKey) -> String? {
  self.as_key().algorithm()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getFormat()>
pub fn PublicKey::format(self : PublicKey) -> String? {
  self.as_key().format()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getEncoded()>
pub fn PublicKey::encoded(self : PublicKey) -> @JniRuntime.JByteArray? {
  self.as_key().encoded()
}

///|
/// Proxy implementing `java.security.PublicKey`.
pub fn PublicKey::implement(
  algorithm? : () -> String? raise?,
  format? : () -> String? raise?,
  encoded? : () -> @JniRuntime.JByteArray? raise?,
) -> PublicKey raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/PublicKey"], (
    __sig,
    _args,
  ) => {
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
  PublicKey::from_jobject(__proxy)
}
