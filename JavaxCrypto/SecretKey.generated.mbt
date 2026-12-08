///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKey>
/// java: javax.crypto.SecretKey
pub struct SecretKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SecretKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SecretKey with fn from_jobject(obj) {
  SecretKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for SecretKey with fn static_class_name() {
  Some(b"javax/crypto/SecretKey")
}

///|
pub impl Eq for SecretKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SecretKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SecretKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SecretKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SecretKey with Eq::{equal, not_equal}

///|
pub extend SecretKey with Hash::{hash_combine, hash}

///|
pub extend SecretKey with Show::{output, to_string}

///|
pub impl @debug.Debug for SecretKey with fn to_repr(self) {
  @debug.Repr::opaque_("SecretKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SecretKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsSecretKey {
  fn as_secret_key(Self) -> SecretKey
}

///|
pub impl IsSecretKey for SecretKey with fn as_secret_key(self) {
  self
}

///|
pub extend SecretKey with IsSecretKey::{as_secret_key}

///|
pub impl @JavaIo.IsSerializable for SecretKey with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SecretKey with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SecretKey with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SecretKey with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsKey for SecretKey with fn as_key(self) {
  @JavaSecurity.Key::from_jobject(self.0)
}

///|
pub extend SecretKey with @JavaSecurity.IsKey::{as_key}

///|
pub impl @JavaxSecurityAuth.IsDestroyable for SecretKey with fn as_destroyable(
  self,
) {
  @JavaxSecurityAuth.Destroyable::from_jobject(self.0)
}

///|
pub extend SecretKey with @JavaxSecurityAuth.IsDestroyable::{as_destroyable}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SecretKey#serialVersionUID>
pub const SecretKey_serialVersionUID : Int64 = -4795878709595146952L

///|
pub fn[T : @JniRuntime.JavaObject] SecretKey::cast(obj : T) -> SecretKey? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getAlgorithm()>
pub fn SecretKey::algorithm(self : SecretKey) -> String? {
  self.as_key().algorithm()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getFormat()>
pub fn SecretKey::format(self : SecretKey) -> String? {
  self.as_key().format()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Key#getEncoded()>
pub fn SecretKey::encoded(self : SecretKey) -> @JniRuntime.JByteArray? {
  self.as_key().encoded()
}

///|
/// Proxy implementing `javax.crypto.SecretKey`.
pub fn SecretKey::implement(
  algorithm? : () -> String? raise?,
  format? : () -> String? raise?,
  encoded? : () -> @JniRuntime.JByteArray? raise?,
) -> SecretKey raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"javax/crypto/SecretKey"], (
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
  SecretKey::from_jobject(__proxy)
}
