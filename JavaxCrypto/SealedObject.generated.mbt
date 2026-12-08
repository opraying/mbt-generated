///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject>
/// java: javax.crypto.SealedObject
pub struct SealedObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SealedObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SealedObject with fn from_jobject(obj) {
  SealedObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for SealedObject with fn static_class_name() {
  Some(b"javax/crypto/SealedObject")
}

///|
pub impl Eq for SealedObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SealedObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SealedObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SealedObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SealedObject with Eq::{equal, not_equal}

///|
pub extend SealedObject with Hash::{hash_combine, hash}

///|
pub extend SealedObject with Show::{output, to_string}

///|
pub impl @debug.Debug for SealedObject with fn to_repr(self) {
  @debug.Repr::opaque_("SealedObject", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SealedObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsSealedObject {
  fn as_sealed_object(Self) -> SealedObject
}

///|
pub impl IsSealedObject for SealedObject with fn as_sealed_object(self) {
  self
}

///|
pub extend SealedObject with IsSealedObject::{as_sealed_object}

///|
pub impl @JavaIo.IsSerializable for SealedObject with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend SealedObject with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SealedObject with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SealedObject with @JavaLang.IsObject::{as_object}

///|
let f_sealed_object__encoded_params : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"javax/crypto/SealedObject", b"encodedParams", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#encodedParams>
pub fn SealedObject::get_encoded_params(
  self : SealedObject,
) -> @JniRuntime.JByteArray? {
  match f_sealed_object__encoded_params.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn SealedObject::set_encoded_params(
  self : SealedObject,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_sealed_object__encoded_params.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_sealed_object__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#getAlgorithm()>
pub fn SealedObject::algorithm(self : SealedObject) -> String? {
  let value = m_sealed_object__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_sealed_object__get_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"getObject", b"(Ljava/security/Key;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#getObject(java.security.Key)>
pub fn[T : @JavaSecurity.IsKey] SealedObject::get_object(
  self : SealedObject,
  key : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_sealed_object__get_object.invoke_obj_obj(
    self.0,
    key.as_key().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_sealed_object__get_object_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"getObject", b"(Ljavax/crypto/Cipher;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#getObject(javax.crypto.Cipher)>
pub fn[T : IsCipher] SealedObject::get_object_cipher(
  self : SealedObject,
  c : T,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let value = m_sealed_object__get_object_cipher.invoke_obj_obj(
    self.0,
    c.as_cipher().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_sealed_object__get_object_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"getObject", b"(Ljava/security/Key;Ljava/lang/String;)Ljava/lang/Object;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#getObject(java.security.Key,%20java.lang.String)>
pub fn[T : @JavaSecurity.IsKey] SealedObject::get_object_string(
  self : SealedObject,
  key : T,
  provider : String,
) -> @JavaLang.Object? raise @JniRuntime.JniError {
  let args = m_sealed_object__get_object_string.borrow_args(2)
  let held0 = key.as_key().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, provider)
  let value = m_sealed_object__get_object_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_sealed_object__get_object_string.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_sealed_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"<init>", b"(Ljavax/crypto/SealedObject;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#SealedObject(javax.crypto.SealedObject)>
pub fn[T : IsSealedObject] SealedObject::new(so : T) -> SealedObject {
  let made = m_sealed_object__new.invoke_new_obj(
    so.as_sealed_object().as_jobject(),
  )
  match made {
    Some(obj) => SealedObject::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SealedObject::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sealed_object__new_serializable_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/SealedObject", b"<init>", b"(Ljava/io/Serializable;Ljavax/crypto/Cipher;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/SealedObject#SealedObject(java.io.Serializable,%20javax.crypto.Cipher)>
pub fn[T0 : @JavaIo.IsSerializable, T1 : IsCipher] SealedObject::new_serializable_cipher(
  object : T0,
  c : T1,
) -> SealedObject raise @JniRuntime.JniError {
  let args = m_sealed_object__new_serializable_cipher.borrow_args(2)
  let held0 = object.as_serializable().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cipher().as_jobject()
  args.set_obj(1, held1)
  let made = m_sealed_object__new_serializable_cipher.invoke_new(args)
  m_sealed_object__new_serializable_cipher.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SealedObject::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SealedObject::cast(obj : T) -> SealedObject? {
  @JniRuntime.cast(obj.as_jobject())
}
