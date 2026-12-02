/// Docs: <https://developer.android.com/reference/javax/crypto/Mac>
/// java: javax.crypto.Mac
pub struct Mac(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Mac with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Mac with from_jobject(obj) {
  Mac(obj)
}

pub impl @JniRuntime.JavaObject for Mac with static_class_name() {
  Some(b"javax/crypto/Mac")
}

pub impl Eq for Mac with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Mac with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Mac with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Mac with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Mac with Eq::{equal, not_equal}

pub extend Mac with Hash::{hash_combine, hash}

pub extend Mac with Show::{output, to_string}

pub impl @debug.Debug for Mac with to_repr(self) {
  @debug.Repr::opaque_("Mac", @debug.Repr::literal(self.0.to_string()))
}

pub extend Mac with @debug.Debug::{to_repr}

pub(open) trait IsMac {
  as_mac(Self) -> Mac
}

pub impl IsMac for Mac with as_mac(self) {
  self
}

pub extend Mac with IsMac::{as_mac}

pub impl @JavaLang.IsCloneable for Mac with as_cloneable(self) {
  @JavaLang.Cloneable::from_jobject(self.0)
}

pub extend Mac with @JavaLang.IsCloneable::{as_cloneable}

pub impl @JavaLang.IsObject for Mac with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend Mac with @JavaLang.IsObject::{as_object}

let m_mac__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getAlgorithm", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getAlgorithm()>
pub fn Mac::algorithm(self : Mac) -> String? {
  let value = m_mac__algorithm.invoke_string_0(self.0)
  value
}

let m_mac__clone : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"clone", b"()Ljava/lang/Object;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#clone()>
pub fn Mac::clone(self : Mac) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_mac__clone.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

let m_mac__do_final : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"doFinal", b"()[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#doFinal()>
pub fn Mac::do_final(self : Mac) -> @JniRuntime.JByteArray? {
  let value = m_mac__do_final.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_mac__do_final_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"doFinal", b"([B)[B", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#doFinal(byte[])>
pub fn Mac::do_final_array_byte(self : Mac, input : @JniRuntime.JByteArray) -> @JniRuntime.JByteArray? {
  let value = m_mac__do_final_array_byte.invoke_obj_obj(self.0, input.as_jobject())
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

let m_mac__do_final_array_byte_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"doFinal", b"([BI)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#doFinal(byte[],%20int)>
pub fn Mac::do_final_array_byte_int(self : Mac, output_ : @JniRuntime.JByteArray, out_offset : Int) -> Unit raise @JniRuntime.JniError {
  let args = m_mac__do_final_array_byte_int.borrow_args(2)
  let held0 = output_.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, out_offset)
  m_mac__do_final_array_byte_int.invoke_void(self.0, args)
  m_mac__do_final_array_byte_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
}

let m_mac__get_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getInstance", b"(Ljava/lang/String;)Ljavax/crypto/Mac;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getInstance(java.lang.String)>
pub fn Mac::get_instance(algorithm : String) -> Mac? raise @JniRuntime.JniError {
  let args = m_mac__get_instance.borrow_args(1)
  args.set_string(0, algorithm)
  let value = m_mac__get_instance.invoke_static_obj(args)
  args.drop_locals()
  m_mac__get_instance.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Mac::from_jobject(obj))
  }
}

let m_mac__get_instance_provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getInstance", b"(Ljava/lang/String;Ljava/security/Provider;)Ljavax/crypto/Mac;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getInstance(java.lang.String,%20java.security.Provider)>
pub fn[T : @JavaSecurity.IsProvider] Mac::get_instance_provider(algorithm : String, provider : T) -> Mac? raise @JniRuntime.JniError {
  let args = m_mac__get_instance_provider.borrow_args(2)
  args.set_string(0, algorithm)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  let value = m_mac__get_instance_provider.invoke_static_obj(args)
  args.drop_locals()
  m_mac__get_instance_provider.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Mac::from_jobject(obj))
  }
}

let m_mac__get_instance_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getInstance", b"(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/Mac;", true)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getInstance(java.lang.String,%20java.lang.String)>
pub fn Mac::get_instance_string(algorithm : String, provider : String) -> Mac? raise @JniRuntime.JniError {
  let args = m_mac__get_instance_string.borrow_args(2)
  args.set_string(0, algorithm)
  args.set_string(1, provider)
  let value = m_mac__get_instance_string.invoke_static_obj(args)
  args.drop_locals()
  m_mac__get_instance_string.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Mac::from_jobject(obj))
  }
}

let m_mac__init : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"init", b"(Ljava/security/Key;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#init(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] Mac::init(self : Mac, key : T) -> Unit raise @JniRuntime.JniError {
  m_mac__init.invoke_void_obj(self.0, key.as_key().as_jobject())
  @JniRuntime.check_jni()
}

let m_mac__init_algorithm_parameter_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"init", b"(Ljava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#init(java.security.Key,%20java.security.spec.AlgorithmParameterSpec)>
pub fn[T0 : @JavaSecurity.IsKey, T1 : @JavaSecuritySpec.IsAlgorithmParameterSpec] Mac::init_algorithm_parameter_spec(self : Mac, key : T0, params : T1) -> Unit raise @JniRuntime.JniError {
  let args = m_mac__init_algorithm_parameter_spec.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = params.as_algorithm_parameter_spec().as_jobject()
  args.set_obj(1, held1)
  m_mac__init_algorithm_parameter_spec.invoke_void(self.0, args)
  m_mac__init_algorithm_parameter_spec.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
}

let m_mac__mac_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getMacLength", b"()I", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getMacLength()>
pub fn Mac::mac_length(self : Mac) -> Int {
  let value = m_mac__mac_length.invoke_i32_0(self.0)
  value
}

let m_mac__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"<init>", b"(Ljavax/crypto/MacSpi;Ljava/security/Provider;Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#Mac(javax.crypto.MacSpi,%20java.security.Provider,%20java.lang.String)>
pub fn[T0 : IsMacSpi, T1 : @JavaSecurity.IsProvider] Mac::new(mac_spi : T0, provider : T1, algorithm : String) -> Mac {
  let args = m_mac__new.borrow_args(3)
  let held0 = mac_spi.as_mac_spi().as_jobject()
  args.set_obj(0, held0)
  let held1 = provider.as_provider().as_jobject()
  args.set_obj(1, held1)
  args.set_string(2, algorithm)
  let made = m_mac__new.invoke_new(args)
  args.drop_locals()
  m_mac__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Mac::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Mac::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_mac__provider : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"getProvider", b"()Ljava/security/Provider;", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#getProvider()>
pub fn Mac::provider(self : Mac) -> @JavaSecurity.Provider? {
  let value = m_mac__provider.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurity.Provider::from_jobject(obj))
  }
}

let m_mac__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"reset", b"()V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#reset()>
pub fn Mac::reset(self : Mac) -> Unit {
  m_mac__reset.invoke_void_0(self.0)
}

let m_mac__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"update", b"(Ljava/nio/ByteBuffer;)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#update(java.nio.ByteBuffer)>
pub fn[T : @JavaNio.IsByteBuffer] Mac::update(self : Mac, input : T) -> Unit {
  m_mac__update.invoke_void_obj(self.0, input.as_byte_buffer().as_jobject())
}

let m_mac__update_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"update", b"([B)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#update(byte[])>
pub fn Mac::update_array_byte(self : Mac, input : @JniRuntime.JByteArray) -> Unit {
  m_mac__update_array_byte.invoke_void_obj(self.0, input.as_jobject())
}

let m_mac__update_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"update", b"([BII)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#update(byte[],%20int,%20int)>
pub fn Mac::update_array_byte_int_int(self : Mac, input : @JniRuntime.JByteArray, offset : Int, len : Int) -> Unit {
  let args = m_mac__update_array_byte_int_int.borrow_args(3)
  let held0 = input.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, len)
  m_mac__update_array_byte_int_int.invoke_void(self.0, args)
  m_mac__update_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
}

let m_mac__update_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"javax/crypto/Mac", b"update", b"(B)V", false)
/// Docs: <https://developer.android.com/reference/javax/crypto/Mac#update(byte)>
pub fn Mac::update_byte(self : Mac, input : Byte) -> Unit {
  let args = m_mac__update_byte.borrow_args(1)
  args.set_byte(0, input)
  m_mac__update_byte.invoke_void(self.0, args)
  m_mac__update_byte.release_args()
}

pub fn[T : @JniRuntime.JavaObject] Mac::cast(obj : T) -> Mac? {
  @JniRuntime.cast(obj.as_jobject())
}

