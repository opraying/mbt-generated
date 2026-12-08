///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec>
/// java: javax.crypto.spec.DESedeKeySpec
pub struct DESedeKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DESedeKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DESedeKeySpec with fn from_jobject(obj) {
  DESedeKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for DESedeKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/DESedeKeySpec")
}

///|
pub impl Eq for DESedeKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DESedeKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DESedeKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DESedeKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DESedeKeySpec with Eq::{equal, not_equal}

///|
pub extend DESedeKeySpec with Hash::{hash_combine, hash}

///|
pub extend DESedeKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for DESedeKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DESedeKeySpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DESedeKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsDESedeKeySpec {
  fn as_de_sede_key_spec(Self) -> DESedeKeySpec
}

///|
pub impl IsDESedeKeySpec for DESedeKeySpec with fn as_de_sede_key_spec(self) {
  self
}

///|
pub extend DESedeKeySpec with IsDESedeKeySpec::{as_de_sede_key_spec}

///|
pub impl @JavaLang.IsObject for DESedeKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DESedeKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for DESedeKeySpec with fn as_key_spec(self) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend DESedeKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec#DES_EDE_KEY_LEN>
pub const DESedeKeySpec_DES_EDE_KEY_LEN : Int32 = 24

///|
let m_de_sede_key_spec__is_parity_adjusted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESedeKeySpec", b"isParityAdjusted", b"([BI)Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec#isParityAdjusted(byte[],%20int)>
pub fn DESedeKeySpec::is_parity_adjusted(
  key : @JniRuntime.JByteArray,
  offset : Int32,
) -> Bool raise @JniRuntime.JniError {
  let args = m_de_sede_key_spec__is_parity_adjusted.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let value = m_de_sede_key_spec__is_parity_adjusted.invoke_static_bool(args)
  m_de_sede_key_spec__is_parity_adjusted.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_de_sede_key_spec__key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESedeKeySpec", b"getKey", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec#getKey()>
pub fn DESedeKeySpec::key(self : DESedeKeySpec) -> @JniRuntime.JByteArray? {
  let value = m_de_sede_key_spec__key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_de_sede_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESedeKeySpec", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec#DESedeKeySpec(byte[])>
pub fn DESedeKeySpec::new(
  key : @JniRuntime.JByteArray,
) -> DESedeKeySpec raise @JniRuntime.JniError {
  let made = m_de_sede_key_spec__new.invoke_new_obj(key.as_jobject())
  match made {
    Some(obj) => DESedeKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_de_sede_key_spec__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/DESedeKeySpec", b"<init>", b"([BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/DESedeKeySpec#DESedeKeySpec(byte[],%20int)>
pub fn DESedeKeySpec::new_int(
  key : @JniRuntime.JByteArray,
  offset : Int32,
) -> DESedeKeySpec raise @JniRuntime.JniError {
  let args = m_de_sede_key_spec__new_int.borrow_args(2)
  let held0 = key.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  let made = m_de_sede_key_spec__new_int.invoke_new(args)
  m_de_sede_key_spec__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => DESedeKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DESedeKeySpec::cast(
  obj : T,
) -> DESedeKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
