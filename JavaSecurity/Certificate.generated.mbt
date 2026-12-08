///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate>
/// java: java.security.Certificate
pub struct Certificate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Certificate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Certificate with fn from_jobject(obj) {
  Certificate(obj)
}

///|
pub impl @JniRuntime.JavaObject for Certificate with fn static_class_name() {
  Some(b"java/security/Certificate")
}

///|
pub impl Eq for Certificate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Certificate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Certificate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Certificate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Certificate with Eq::{equal, not_equal}

///|
pub extend Certificate with Hash::{hash_combine, hash}

///|
pub extend Certificate with Show::{output, to_string}

///|
pub impl @debug.Debug for Certificate with fn to_repr(self) {
  @debug.Repr::opaque_("Certificate", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Certificate with @debug.Debug::{to_repr}

///|
pub(open) trait IsCertificate {
  fn as_certificate(Self) -> Certificate
}

///|
pub impl IsCertificate for Certificate with fn as_certificate(self) {
  self
}

///|
pub extend Certificate with IsCertificate::{as_certificate}

///|
pub fn Certificate::as_object(self : Certificate) -> @JniRuntime.JObject {
  self.0
}

///|
let m_certificate__decode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"decode", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#decode(java.io.InputStream)>
pub fn Certificate::decode(
  self : Certificate,
  arg0 : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_certificate__decode.invoke_void_obj(self.0, arg0.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_certificate__encode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"encode", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#encode(java.io.OutputStream)>
pub fn Certificate::encode(
  self : Certificate,
  arg0 : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  m_certificate__encode.invoke_void_obj(self.0, arg0.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_certificate__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"getFormat", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#getFormat()>
pub fn Certificate::format(self : Certificate) -> String? {
  let value = m_certificate__format.invoke_string_0(self.0)
  value
}

///|
let m_certificate__guarantor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"getGuarantor", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#getGuarantor()>
pub fn Certificate::guarantor(self : Certificate) -> Principal? {
  let value = m_certificate__guarantor.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Principal::from_jobject(obj))
  }
}

///|
let m_certificate__principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"getPrincipal", b"()Ljava/security/Principal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#getPrincipal()>
pub fn Certificate::principal(self : Certificate) -> Principal? {
  let value = m_certificate__principal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Principal::from_jobject(obj))
  }
}

///|
let m_certificate__public_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"getPublicKey", b"()Ljava/security/PublicKey;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#getPublicKey()>
pub fn Certificate::public_key(self : Certificate) -> PublicKey? {
  let value = m_certificate__public_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PublicKey::from_jobject(obj))
  }
}

///|
let m_certificate__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Certificate", b"toString", b"(Z)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Certificate#toString(boolean)>
pub fn Certificate::to_string_(self : Certificate, b : Bool) -> String? {
  let args = m_certificate__to_string_.borrow_args(1)
  args.set_bool(0, b)
  let value = m_certificate__to_string_.invoke_string(self.0, args)
  m_certificate__to_string_.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Certificate::cast(obj : T) -> Certificate? {
  @JniRuntime.cast(obj.as_jobject())
}
