///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec>
/// java: javax.crypto.spec.PBEKeySpec
pub struct PBEKeySpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PBEKeySpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PBEKeySpec with fn from_jobject(obj) {
  PBEKeySpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for PBEKeySpec with fn static_class_name() {
  Some(b"javax/crypto/spec/PBEKeySpec")
}

///|
pub impl Eq for PBEKeySpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PBEKeySpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PBEKeySpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PBEKeySpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PBEKeySpec with Eq::{equal, not_equal}

///|
pub extend PBEKeySpec with Hash::{hash_combine, hash}

///|
pub extend PBEKeySpec with Show::{output, to_string}

///|
pub impl @debug.Debug for PBEKeySpec with fn to_repr(self) {
  @debug.Repr::opaque_("PBEKeySpec", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PBEKeySpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsPBEKeySpec {
  fn as_pbe_key_spec(Self) -> PBEKeySpec
}

///|
pub impl IsPBEKeySpec for PBEKeySpec with fn as_pbe_key_spec(self) {
  self
}

///|
pub extend PBEKeySpec with IsPBEKeySpec::{as_pbe_key_spec}

///|
pub impl @JavaLang.IsObject for PBEKeySpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PBEKeySpec with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecuritySpec.IsKeySpec for PBEKeySpec with fn as_key_spec(self) {
  @JavaSecuritySpec.KeySpec::from_jobject(self.0)
}

///|
pub extend PBEKeySpec with @JavaSecuritySpec.IsKeySpec::{as_key_spec}

///|
let m_pbe_key_spec__clear_password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"clearPassword", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#clearPassword()>
pub fn PBEKeySpec::clear_password(self : PBEKeySpec) -> Unit {
  m_pbe_key_spec__clear_password.invoke_void_0(self.0)
}

///|
let m_pbe_key_spec__iteration_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"getIterationCount", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#getIterationCount()>
pub fn PBEKeySpec::iteration_count(self : PBEKeySpec) -> Int32 {
  let value = m_pbe_key_spec__iteration_count.invoke_i32_0(self.0)
  value
}

///|
let m_pbe_key_spec__key_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"getKeyLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#getKeyLength()>
pub fn PBEKeySpec::key_length(self : PBEKeySpec) -> Int32 {
  let value = m_pbe_key_spec__key_length.invoke_i32_0(self.0)
  value
}

///|
let m_pbe_key_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"<init>", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#PBEKeySpec(char[])>
pub fn PBEKeySpec::new(password : @JniRuntime.JCharArray) -> PBEKeySpec {
  let made = m_pbe_key_spec__new.invoke_new_obj(password.as_jobject())
  match made {
    Some(obj) => PBEKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PBEKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pbe_key_spec__new_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"<init>", b"([C[BI)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#PBEKeySpec(char[],%20byte[],%20int)>
pub fn PBEKeySpec::new_array_byte_int(
  password : @JniRuntime.JCharArray,
  salt : @JniRuntime.JByteArray,
  iteration_count : Int32,
) -> PBEKeySpec {
  let args = m_pbe_key_spec__new_array_byte_int.borrow_args(3)
  let held0 = password.as_jobject()
  args.set_obj(0, held0)
  let held1 = salt.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, iteration_count)
  let made = m_pbe_key_spec__new_array_byte_int.invoke_new(args)
  m_pbe_key_spec__new_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PBEKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PBEKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pbe_key_spec__new_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"<init>", b"([C[BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#PBEKeySpec(char[],%20byte[],%20int,%20int)>
pub fn PBEKeySpec::new_array_byte_int_int(
  password : @JniRuntime.JCharArray,
  salt : @JniRuntime.JByteArray,
  iteration_count : Int32,
  key_length : Int32,
) -> PBEKeySpec {
  let args = m_pbe_key_spec__new_array_byte_int_int.borrow_args(4)
  let held0 = password.as_jobject()
  args.set_obj(0, held0)
  let held1 = salt.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, iteration_count)
  args.set_i32(3, key_length)
  let made = m_pbe_key_spec__new_array_byte_int_int.invoke_new(args)
  m_pbe_key_spec__new_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => PBEKeySpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PBEKeySpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pbe_key_spec__password : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"getPassword", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#getPassword()>
pub fn PBEKeySpec::password(self : PBEKeySpec) -> @JniRuntime.JCharArray? {
  let value = m_pbe_key_spec__password.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_pbe_key_spec__salt : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/spec/PBEKeySpec", b"getSalt", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/spec/PBEKeySpec#getSalt()>
pub fn PBEKeySpec::salt(self : PBEKeySpec) -> @JniRuntime.JByteArray? {
  let value = m_pbe_key_spec__salt.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PBEKeySpec::cast(obj : T) -> PBEKeySpec? {
  @JniRuntime.cast(obj.as_jobject())
}
