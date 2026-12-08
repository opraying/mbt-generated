///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject>
/// java: java.security.SignedObject
pub struct SignedObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SignedObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SignedObject with fn from_jobject(obj) {
  SignedObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for SignedObject with fn static_class_name() {
  Some(b"java/security/SignedObject")
}

///|
pub impl Eq for SignedObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SignedObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SignedObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SignedObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SignedObject with Eq::{equal, not_equal}

///|
pub extend SignedObject with Hash::{hash_combine, hash}

///|
pub extend SignedObject with Show::{output, to_string}

///|
pub impl @debug.Debug for SignedObject with fn to_repr(self) {
  @debug.Repr::opaque_("SignedObject", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SignedObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsSignedObject {
  fn as_signed_object(Self) -> SignedObject
}

///|
pub impl IsSignedObject for SignedObject with fn as_signed_object(self) {
  self
}

///|
pub extend SignedObject with IsSignedObject::{as_signed_object}

///|
pub fn SignedObject::as_serializable(
  self : SignedObject,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn SignedObject::as_object(self : SignedObject) -> @JniRuntime.JObject {
  self.0
}

///|
let m_signed_object__algorithm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignedObject", b"getAlgorithm", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject#getAlgorithm()>
pub fn SignedObject::algorithm(self : SignedObject) -> String? {
  let value = m_signed_object__algorithm.invoke_string_0(self.0)
  value
}

///|
let m_signed_object__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignedObject", b"<init>", b"(Ljava/io/Serializable;Ljava/security/PrivateKey;Ljava/security/Signature;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject#SignedObject(java.io.Serializable,%20java.security.PrivateKey,%20java.security.Signature)>
pub fn[T1 : IsPrivateKey, T2 : IsSignature] SignedObject::new(
  object : @JniRuntime.JObject,
  signing_key : T1,
  signing_engine : T2,
) -> SignedObject raise @JniRuntime.JniError {
  let args = m_signed_object__new.borrow_args(3)
  let held0 = object.as_jobject()
  args.set_obj(0, held0)
  let held1 = signing_key.as_private_key().as_jobject()
  args.set_obj(1, held1)
  let held2 = signing_engine.as_signature().as_jobject()
  args.set_obj(2, held2)
  let made = m_signed_object__new.invoke_new(args)
  m_signed_object__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => SignedObject::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_signed_object__object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignedObject", b"getObject", b"()Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject#getObject()>
pub fn SignedObject::object(
  self : SignedObject,
) -> @JniRuntime.JObject? raise @JniRuntime.JniError {
  let value = m_signed_object__object.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_signed_object__signature : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignedObject", b"getSignature", b"()[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject#getSignature()>
pub fn SignedObject::signature(self : SignedObject) -> @JniRuntime.JByteArray? {
  let value = m_signed_object__signature.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
let m_signed_object__verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/SignedObject", b"verify", b"(Ljava/security/PublicKey;Ljava/security/Signature;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/SignedObject#verify(java.security.PublicKey,%20java.security.Signature)>
pub fn[T0 : IsPublicKey, T1 : IsSignature] SignedObject::verify(
  self : SignedObject,
  verification_key : T0,
  verification_engine : T1,
) -> Bool raise @JniRuntime.JniError {
  let args = m_signed_object__verify.borrow_args(2)
  let held0 = verification_key.as_public_key().as_jobject()
  args.set_obj(0, held0)
  let held1 = verification_engine.as_signature().as_jobject()
  args.set_obj(1, held1)
  let value = m_signed_object__verify.invoke_bool(self.0, args)
  m_signed_object__verify.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SignedObject::cast(obj : T) -> SignedObject? {
  @JniRuntime.cast(obj.as_jobject())
}
