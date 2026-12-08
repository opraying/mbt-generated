///|
/// Wrapper for a master key used in the library.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey>
/// java: androidx.security.crypto.MasterKey
pub struct MasterKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MasterKey with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MasterKey with fn from_jobject(obj) {
  MasterKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for MasterKey with fn static_class_name() {
  Some(b"androidx/security/crypto/MasterKey")
}

///|
pub impl Eq for MasterKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MasterKey with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MasterKey with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MasterKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MasterKey with Eq::{equal, not_equal}

///|
pub extend MasterKey with Hash::{hash_combine, hash}

///|
pub extend MasterKey with Show::{output, to_string}

///|
pub impl @debug.Debug for MasterKey with fn to_repr(self) {
  @debug.Repr::opaque_("MasterKey", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MasterKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsMasterKey {
  fn as_master_key(Self) -> MasterKey
}

///|
pub impl IsMasterKey for MasterKey with fn as_master_key(self) {
  self
}

///|
pub extend MasterKey with IsMasterKey::{as_master_key}

///|
pub impl @JavaLang.IsObject for MasterKey with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MasterKey with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#DEFAULT_AES_GCM_MASTER_KEY_SIZE>
pub const MasterKey_DEFAULT_AES_GCM_MASTER_KEY_SIZE : Int32 = 256

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#DEFAULT_MASTER_KEY_ALIAS>
pub const MasterKey_DEFAULT_MASTER_KEY_ALIAS : String = "_androidx_security_master_key_"

///|
let m_master_key__default_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"getDefaultAuthenticationValidityDurationSeconds",
  b"()I", true,
)

///|
/// The default validity period for authentication in seconds.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#getDefaultAuthenticationValidityDurationSeconds()>
pub fn MasterKey::default_authentication_validity_duration_seconds() -> Int32 {
  let value = m_master_key__default_authentication_validity_duration_seconds.invoke_static_i32_0()
  value
}

///|
let m_master_key__is_key_store_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"isKeyStoreBacked", b"()Z", false,
)

///|
/// Checks if this key is backed by the Android Keystore.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#isKeyStoreBacked()>
pub fn MasterKey::is_key_store_backed(self : MasterKey) -> Bool {
  let value = m_master_key__is_key_store_backed.invoke_bool_0(self.0)
  value
}

///|
let m_master_key__is_strong_box_backed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"isStrongBoxBacked", b"()Z", false,
)

///|
/// Gets whether the key is backed by strong box.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#isStrongBoxBacked()>
pub fn MasterKey::is_strong_box_backed(self : MasterKey) -> Bool {
  let value = m_master_key__is_strong_box_backed.invoke_bool_0(self.0)
  value
}

///|
let m_master_key__is_user_authentication_required : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"isUserAuthenticationRequired", b"()Z",
  false,
)

///|
/// Gets whether user authentication is required to use this key.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#isUserAuthenticationRequired()>
pub fn MasterKey::is_user_authentication_required(self : MasterKey) -> Bool {
  let value = m_master_key__is_user_authentication_required.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_master_key__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#toString()>
pub fn MasterKey::to_string_(self : MasterKey) -> String {
  let value = m_master_key__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_master_key__user_authentication_validity_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/security/crypto/MasterKey", b"getUserAuthenticationValidityDurationSeconds",
  b"()I", false,
)

///|
/// Gets the duration in seconds that the key is unlocked for following user authentication.
/// Docs: <https://developer.android.com/reference/androidx/security/crypto/MasterKey#getUserAuthenticationValidityDurationSeconds()>
pub fn MasterKey::user_authentication_validity_duration_seconds(
  self : MasterKey,
) -> Int32 {
  let value = m_master_key__user_authentication_validity_duration_seconds.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MasterKey::cast(obj : T) -> MasterKey? {
  @JniRuntime.cast(obj.as_jobject())
}
