///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner>
/// java: java.security.CodeSigner
pub struct CodeSigner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CodeSigner with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CodeSigner with fn from_jobject(obj) {
  CodeSigner(obj)
}

///|
pub impl @JniRuntime.JavaObject for CodeSigner with fn static_class_name() {
  Some(b"java/security/CodeSigner")
}

///|
pub impl Eq for CodeSigner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CodeSigner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CodeSigner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CodeSigner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CodeSigner with Eq::{equal, not_equal}

///|
pub extend CodeSigner with Hash::{hash_combine, hash}

///|
pub extend CodeSigner with Show::{output, to_string}

///|
pub impl @debug.Debug for CodeSigner with fn to_repr(self) {
  @debug.Repr::opaque_("CodeSigner", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CodeSigner with @debug.Debug::{to_repr}

///|
pub(open) trait IsCodeSigner {
  fn as_code_signer(Self) -> CodeSigner
}

///|
pub impl IsCodeSigner for CodeSigner with fn as_code_signer(self) {
  self
}

///|
pub extend CodeSigner with IsCodeSigner::{as_code_signer}

///|
pub fn CodeSigner::as_serializable(self : CodeSigner) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CodeSigner::as_object(self : CodeSigner) -> @JniRuntime.JObject {
  self.0
}

///|
let m_code_signer__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#equals(java.lang.Object)>
pub fn CodeSigner::equals(self : CodeSigner, obj : @JniRuntime.JObject) -> Bool {
  let value = m_code_signer__equals.invoke_bool_obj(self.0, obj.as_jobject())
  value
}

///|
let m_code_signer__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#hashCode()>
pub fn CodeSigner::hash_code(self : CodeSigner) -> Int32 {
  let value = m_code_signer__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_code_signer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"<init>", b"(Ljava/security/cert/CertPath;Ljava/security/Timestamp;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#CodeSigner(java.security.cert.CertPath,%20java.security.Timestamp)>
pub fn[T0 : @JavaSecurityCert.IsCertPath, T1 : IsTimestamp] CodeSigner::new(
  signer_cert_path : T0,
  timestamp : T1,
) -> CodeSigner {
  let args = m_code_signer__new.borrow_args(2)
  let held0 = signer_cert_path.as_cert_path().as_jobject()
  args.set_obj(0, held0)
  let held1 = timestamp.as_timestamp().as_jobject()
  args.set_obj(1, held1)
  let made = m_code_signer__new.invoke_new(args)
  m_code_signer__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CodeSigner::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CodeSigner::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_code_signer__signer_cert_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"getSignerCertPath", b"()Ljava/security/cert/CertPath;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#getSignerCertPath()>
pub fn CodeSigner::signer_cert_path(
  self : CodeSigner,
) -> @JavaSecurityCert.CertPath? {
  let value = m_code_signer__signer_cert_path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.CertPath::from_jobject(obj))
  }
}

///|
let m_code_signer__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"getTimestamp", b"()Ljava/security/Timestamp;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#getTimestamp()>
pub fn CodeSigner::timestamp(self : CodeSigner) -> Timestamp? {
  let value = m_code_signer__timestamp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Timestamp::from_jobject(obj))
  }
}

///|
let m_code_signer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSigner", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSigner#toString()>
pub fn CodeSigner::to_string_(self : CodeSigner) -> String? {
  let value = m_code_signer__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CodeSigner::cast(obj : T) -> CodeSigner? {
  @JniRuntime.cast(obj.as_jobject())
}
