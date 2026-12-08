///|
/// Docs: <https://developer.android.com/reference/java/security/PrivateKey>
/// java: java.security.PrivateKey
pub struct PrivateKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrivateKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrivateKey with fn from_jobject(obj) {
  PrivateKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrivateKey with fn static_class_name() {
  Some(b"java/security/PrivateKey")
}

///|
pub impl Eq for PrivateKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrivateKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrivateKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrivateKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrivateKey with Eq::{equal, not_equal}

///|
pub extend PrivateKey with Hash::{hash_combine, hash}

///|
pub extend PrivateKey with Show::{output, to_string}

///|
pub impl @debug.Debug for PrivateKey with fn to_repr(self) {
  @debug.Repr::opaque_("PrivateKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PrivateKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrivateKey {
  fn as_private_key(Self) -> PrivateKey
}

///|
pub impl IsPrivateKey for PrivateKey with fn as_private_key(self) {
  self
}

///|
pub extend PrivateKey with IsPrivateKey::{as_private_key}

///|
pub fn PrivateKey::as_serializable(self : PrivateKey) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PrivateKey::as_object(self : PrivateKey) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsKey for PrivateKey with fn as_key(self) {
  Key::from_jobject(self.0)
}

///|
pub extend PrivateKey with IsKey::{as_key}

///|
pub impl @JavaxSecurityAuth.IsDestroyable for PrivateKey with fn as_destroyable(
  self,
) {
  @JavaxSecurityAuth.Destroyable::from_jobject(self.0)
}

///|
pub extend PrivateKey with @JavaxSecurityAuth.IsDestroyable::{as_destroyable}

///|
/// Docs: <https://developer.android.com/reference/java/security/PrivateKey#serialVersionUID>
pub const PrivateKey_serialVersionUID : Int64 = 6034044314589513430L

///|
pub fn[T : @JniRuntime.JavaObject] PrivateKey::cast(obj : T) -> PrivateKey? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getAlgorithm()>
pub fn PrivateKey::algorithm(self : PrivateKey) -> String? {
  self.as_key().algorithm()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getFormat()>
pub fn PrivateKey::format(self : PrivateKey) -> String? {
  self.as_key().format()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getEncoded()>
pub fn PrivateKey::encoded(self : PrivateKey) -> @JniRuntime.JByteArray? {
  self.as_key().encoded()
}

///|
/// Proxy implementing `java.security.PrivateKey`.
pub fn PrivateKey::implement(
  algorithm? : () -> String? raise?,
  format? : () -> String? raise?,
  encoded? : () -> @JniRuntime.JByteArray? raise?,
) -> PrivateKey raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/PrivateKey"], (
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
  PrivateKey::from_jobject(__proxy)
}
