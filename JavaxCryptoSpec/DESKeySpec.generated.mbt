///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec>
/// java: javax.crypto.spec.DESKeySpec
pub struct DESKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DESKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DESKeySpec with fn from_jobject(obj) {
  DESKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DESKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DESKeySpec")
}

///|
pub impl Eq for DESKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DESKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DESKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DESKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DESKeySpec with Eq::{equal, not_equal}

///|
pub extend DESKeySpec with Hash::{hash_combine, hash}

///|
pub extend DESKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DESKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_("DESKeySpec", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DESKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDESKeySpec {
  fn as_des_key_spec(Self) -> DESKeySpec
}

///|
pub impl IsDESKeySpec for DESKeySpec with fn as_des_key_spec(self) {
  self
}

///|
pub extend DESKeySpec with IsDESKeySpec::{as_des_key_spec}

///|
pub impl @JavaLang.IsObject for DESKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DESKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for DESKeySpec with fn as_key_spec(self) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend DESKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#DES_KEY_LEN>
pub const DESKeySpec_DES_KEY_LEN : Int32 = 8

///|
let m_des_key_spec__is_parity_adjusted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESKeySpec", b"isParityAdjusted", b"([BI)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#isParityAdjusted(byte[],%20int)>
pub fn DESKeySpec::is_parity_adjusted(
  key : @JniRuntime.JByteArray,
  offset : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_des_key_spec__is_parity_adjusted.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_des_key_spec__is_parity_adjusted.invoke_static_bool(args)
  m_des_key_spec__is_parity_adjusted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_des_key_spec__is_weak : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESKeySpec", b"isWeak", b"([BI)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#isWeak(byte[],%20int)>
pub fn DESKeySpec::is_weak(
  key : @JniRuntime.JByteArray,
  offset : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_des_key_spec__is_weak.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_des_key_spec__is_weak.invoke_static_bool(args)
  m_des_key_spec__is_weak.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_des_key_spec__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESKeySpec", b"getKey", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#getKey()>
pub fn DESKeySpec::key(self : DESKeySpec) -> @JniRuntime.JByteArray? {
  let value = m_des_key_spec__key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_des_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESKeySpec", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#DESKeySpec(byte[])>
pub fn DESKeySpec::new(
  key : @JniRuntime.JByteArray,
) -> DESKeySpec raise @JniRuntime.JniError {
  let made = m_des_key_spec__new.invoke_new_obj(key.as_jobject())
  match made {
    Some(obj) => DESKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_des_key_spec__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESKeySpec", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESKeySpec#DESKeySpec(byte[],%20int)>
pub fn DESKeySpec::new_int(
  key : @JniRuntime.JByteArray,
  offset : Int32,
) -> DESKeySpec raise @JniRuntime.JniError {
  let args = m_des_key_spec__new_int.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let made = m_des_key_spec__new_int.invoke_new(args)
  m_des_key_spec__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DESKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DESKeySpec::cast(obj : T) -> DESKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
