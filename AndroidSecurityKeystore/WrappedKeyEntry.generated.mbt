///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry>
/// java: android.security.keystore.WrappedKeyEntry
pub struct WrappedKeyEntry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WrappedKeyEntry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WrappedKeyEntry with fn from_jobject(obj) {
  WrappedKeyEntry(obj)
}

///|
pub impl @JniRuntime.JavaObject for WrappedKeyEntry with fn static_class_name() {
  Some(b"android/security/keystore/WrappedKeyEntry")
}

///|
pub impl Eq for WrappedKeyEntry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WrappedKeyEntry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WrappedKeyEntry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WrappedKeyEntry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WrappedKeyEntry with Eq::{equal, not_equal}

///|
pub extend WrappedKeyEntry with Hash::{hash_combine, hash}

///|
pub extend WrappedKeyEntry with Show::{output, to_string}

///|
pub impl @debug.Debug for WrappedKeyEntry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WrappedKeyEntry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WrappedKeyEntry with @debug.Debug::{to_repr}

///|
pub(open) trait IsWrappedKeyEntry {
  fn as_wrapped_key_entry(Self) -> WrappedKeyEntry
}

///|
pub impl IsWrappedKeyEntry for WrappedKeyEntry with fn as_wrapped_key_entry(
  self,
) {
  self
}

///|
pub extend WrappedKeyEntry with IsWrappedKeyEntry::{as_wrapped_key_entry}

///|
pub impl @JavaLang.IsObject for WrappedKeyEntry with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WrappedKeyEntry with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsKeyStore_Entry for WrappedKeyEntry with fn as_key_store_entry(
  self,
) {
  @JavaSecurity.KeyStore_Entry::from_jobject(self.0)
}

///|
pub extend WrappedKeyEntry with @JavaSecurity.IsKeyStore_Entry::{
  as_key_store_entry,
}

///|
let m_wrapped_key_entry__algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/WrappedKeyEntry", b"getAlgorithmParameterSpec", b"()Ljava/security/spec/AlgorithmParameterSpec;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry#getAlgorithmParameterSpec()>
pub fn WrappedKeyEntry::algorithm_parameter_spec(
  self : WrappedKeyEntry,
) -> @JavaSecuritySpec.AlgorithmParameterSpec? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_wrapped_key_entry__algorithm_parameter_spec.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@JavaSecuritySpec.AlgorithmParameterSpec::from_jobject(obj))
  }
}

///|
pub fn WrappedKeyEntry::algorithm_parameter_spec_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wrapped_key_entry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/WrappedKeyEntry", b"<init>", b"([BLjava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry#WrappedKeyEntry(byte[],%20java.lang.String,%20java.lang.String,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T : @JavaSecuritySpec.IsAlgorithmParameterSpec] WrappedKeyEntry::new(
  wrapped_key_bytes : @JniRuntime.JByteArray,
  wrapping_key_alias : String,
  transformation : String,
  algorithm_parameter_spec : T,
) -> WrappedKeyEntry raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_wrapped_key_entry__new.borrow_args(4)
  let held0 = wrapped_key_bytes.as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, wrapping_key_alias)
  args.set_string(2, transformation)
  let held3 = algorithm_parameter_spec
    .as_algorithm_parameter_spec()
    .as_jobject()
  args.set_obj(3, held3)
  let made = m_wrapped_key_entry__new.invoke_new(args)
  args.drop_locals()
  m_wrapped_key_entry__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => WrappedKeyEntry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WrappedKeyEntry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn WrappedKeyEntry::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wrapped_key_entry__transformation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/WrappedKeyEntry", b"getTransformation", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry#getTransformation()>
pub fn WrappedKeyEntry::transformation(
  self : WrappedKeyEntry,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_wrapped_key_entry__transformation.invoke_string_0(self.0)
  value
}

///|
pub fn WrappedKeyEntry::transformation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wrapped_key_entry__wrapped_key_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/WrappedKeyEntry", b"getWrappedKeyBytes", b"()[B", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry#getWrappedKeyBytes()>
pub fn WrappedKeyEntry::wrapped_key_bytes(
  self : WrappedKeyEntry,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_wrapped_key_entry__wrapped_key_bytes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn WrappedKeyEntry::wrapped_key_bytes_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_wrapped_key_entry__wrapping_key_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/security/keystore/WrappedKeyEntry", b"getWrappingKeyAlias", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/security/keystore/WrappedKeyEntry#getWrappingKeyAlias()>
pub fn WrappedKeyEntry::wrapping_key_alias(
  self : WrappedKeyEntry,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_wrapped_key_entry__wrapping_key_alias.invoke_string_0(self.0)
  value
}

///|
pub fn WrappedKeyEntry::wrapping_key_alias_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] WrappedKeyEntry::cast(
  obj : T,
) -> WrappedKeyEntry? {
  @JniRuntime.cast(obj.as_jobject())
}
