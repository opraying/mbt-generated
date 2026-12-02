/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi>
/// java: javax.crypto.MacSpi
pub struct MacSpi(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MacSpi with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MacSpi with from_jobject(obj) {
  MacSpi(obj)
}

pub impl @JniRuntime.JavaObject for MacSpi with static_class_name() {
  Some(b"javax/crypto/MacSpi")
}

pub impl Eq for MacSpi with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MacSpi with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MacSpi with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MacSpi with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MacSpi with Eq::{equal, not_equal}

pub extend MacSpi with Hash::{hash_combine, hash}

pub extend MacSpi with Show::{output, to_string}

pub impl @debug.Debug for MacSpi with to_repr(self) {
  @debug.Repr::opaque_("MacSpi", @debug.Repr::literal(self.0.to_string()))
}

pub extend MacSpi with @debug.Debug::{to_repr}

pub(open) trait IsMacSpi {
  as_mac_spi(Self) -> MacSpi
}

pub impl IsMacSpi for MacSpi with as_mac_spi(self) {
  self
}

pub extend MacSpi with IsMacSpi::{as_mac_spi}

pub impl @JavaLang.IsObject for MacSpi with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MacSpi with @JavaLang.IsObject::{as_object}

let m_mac_spi__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"clone", b"()Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#clone()>
pub fn MacSpi::clone(self : MacSpi) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_mac_spi__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_mac_spi__engine_do_final : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineDoFinal", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineDoFinal()>
pub fn MacSpi::engine_do_final(self : MacSpi) -> @JniRuntime.JByteArray? {
  let value = m_mac_spi__engine_do_final.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_mac_spi__engine_get_mac_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineGetMacLength", b"()I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineGetMacLength()>
pub fn MacSpi::engine_get_mac_length(self : MacSpi) -> Int {
  let value = m_mac_spi__engine_get_mac_length.invoke_i32_0(self.0)
  value
}

let m_mac_spi__engine_init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineInit", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineInit(java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec] MacSpi::engine_init(self : MacSpi, arg0 : T0, arg1 : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_mac_spi__engine_init.borrow_args(2)
  let held0 = arg0.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = arg1.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  m_mac_spi__engine_init.invoke_void(self.0, args)
  m_mac_spi__engine_init.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_mac_spi__engine_reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineReset", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineReset()>
pub fn MacSpi::engine_reset(self : MacSpi) -> Unit {
  m_mac_spi__engine_reset.invoke_void_0(self.0)
}

let m_mac_spi__engine_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineUpdate", b"(Ljava/nio/ByteBuffer;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineUpdate(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] MacSpi::engine_update(self : MacSpi, input : T) -> Unit {
  m_mac_spi__engine_update.invoke_void_obj(self.0, input.as_byte_buffer().as_jobject())
}

let m_mac_spi__engine_update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineUpdate", b"([BII)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineUpdate(byte[],%20int,%20int)>
pub fn MacSpi::engine_update_array_byte_int_int(self : MacSpi, arg0 : @JniRuntime.JByteArray, arg1 : Int, arg2 : Int) -> Unit {
  let args = m_mac_spi__engine_update_array_byte_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  m_mac_spi__engine_update_array_byte_int_int.invoke_void(self.0, args)
  m_mac_spi__engine_update_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_mac_spi__engine_update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"engineUpdate", b"(B)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#engineUpdate(byte)>
pub fn MacSpi::engine_update_byte(self : MacSpi, arg0 : Byte) -> Unit {
  let args = m_mac_spi__engine_update_byte.borrow_args(1)
  args.set_byte(0, arg0)
  m_mac_spi__engine_update_byte.invoke_void(self.0, args)
  m_mac_spi__engine_update_byte.release_args()
}

let m_mac_spi__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/MacSpi", b"<init>", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/MacSpi#MacSpi()>
pub fn MacSpi::new() -> MacSpi {
  let made = m_mac_spi__new.invoke_new_0()
  match made {
    Some(obj) => MacSpi::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MacSpi::from_jobject(@JniRuntime.null_object())
    }
  }
}

pub fn[T : @JniRuntime.JavaObject] MacSpi::cast(obj : T) -> MacSpi? {
  @JniRuntime.cast(obj.as_jobject())
}

