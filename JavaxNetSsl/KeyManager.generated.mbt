///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/KeyManager>
/// java: javax.net.ssl.KeyManager
pub struct KeyManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyManager with fn from_jobject(obj) {
  KeyManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyManager with fn static_class_name() {
  Some(b"javax/net/ssl/KeyManager")
}

///|
pub impl Eq for KeyManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyManager with Eq::{equal, not_equal}

///|
pub extend KeyManager with Hash::{hash_combine, hash}

///|
pub extend KeyManager with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyManager with fn to_repr(self) {
  @debug.Repr::opaque_("KeyManager", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend KeyManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyManager {
  fn as_key_manager(Self) -> KeyManager
}

///|
pub impl IsKeyManager for KeyManager with fn as_key_manager(self) {
  self
}

///|
pub extend KeyManager with IsKeyManager::{as_key_manager}

///|
pub impl @JavaLang.IsObject for KeyManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyManager with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] KeyManager::cast(obj : T) -> KeyManager? {
  @JniRuntime.cast(obj.as_jobject())
}
