///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource>
/// java: java.security.CodeSource
pub struct CodeSource(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CodeSource with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CodeSource with fn from_jobject(obj) {
  CodeSource(obj)
}

///|
pub impl @JniRuntime.JavaObject for CodeSource with fn static_class_name() {
  Some(b"java/security/CodeSource")
}

///|
pub impl Eq for CodeSource with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CodeSource with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CodeSource with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CodeSource with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CodeSource with Eq::{equal, not_equal}

///|
pub extend CodeSource with Hash::{hash_combine, hash}

///|
pub extend CodeSource with Show::{output, to_string}

///|
pub impl @debug.Debug for CodeSource with fn to_repr(self) {
  @debug.Repr::opaque_("CodeSource", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CodeSource with @debug.Debug::{to_repr}

///|
pub(open) trait IsCodeSource {
  fn as_code_source(Self) -> CodeSource
}

///|
pub impl IsCodeSource for CodeSource with fn as_code_source(self) {
  self
}

///|
pub extend CodeSource with IsCodeSource::{as_code_source}

///|
pub fn CodeSource::as_serializable(self : CodeSource) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn CodeSource::as_object(self : CodeSource) -> @JniRuntime.JObject {
  self.0
}

///|
let m_code_source__certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"getCertificates", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#getCertificates()>
pub fn CodeSource::certificates(
  self : CodeSource,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_code_source__certificates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_code_source__code_signers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"getCodeSigners", b"()[Ljava/security/CodeSigner;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#getCodeSigners()>
pub fn CodeSource::code_signers(
  self : CodeSource,
) -> @JniRuntime.JObjectArray[CodeSigner]? {
  let value = m_code_source__code_signers.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_code_source__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"implies", b"(Ljava/security/CodeSource;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#implies(java.security.CodeSource)>
pub fn[T : IsCodeSource] CodeSource::implies(
  self : CodeSource,
  codesource : T,
) -> Bool {
  let value = m_code_source__implies.invoke_bool_obj(
    self.0,
    codesource.as_code_source().as_jobject(),
  )
  value
}

///|
let m_code_source__location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"getLocation", b"()Ljava/net/URL;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#getLocation()>
pub fn CodeSource::location(self : CodeSource) -> @JniRuntime.JObject? {
  let value = m_code_source__location.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_code_source__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"<init>", b"(Ljava/net/URL;[Ljava/security/CodeSigner;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#CodeSource(java.net.URL,%20java.security.CodeSigner[])>
pub fn CodeSource::new(
  url : @JniRuntime.JObject,
  signers : @JniRuntime.JObjectArray[CodeSigner],
) -> CodeSource {
  let args = m_code_source__new.borrow_args(2)
  let held0 = url.as_jobject()
  args.set_obj(0, held0)
  let held1 = signers.as_jobject()
  args.set_obj(1, held1)
  let made = m_code_source__new.invoke_new(args)
  m_code_source__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CodeSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CodeSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_code_source__new_array_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/CodeSource", b"<init>", b"(Ljava/net/URL;[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/CodeSource#CodeSource(java.net.URL,%20java.security.cert.Certificate[])>
pub fn CodeSource::new_array_certificate(
  url : @JniRuntime.JObject,
  certs : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> CodeSource {
  let args = m_code_source__new_array_certificate.borrow_args(2)
  let held0 = url.as_jobject()
  args.set_obj(0, held0)
  let held1 = certs.as_jobject()
  args.set_obj(1, held1)
  let made = m_code_source__new_array_certificate.invoke_new(args)
  m_code_source__new_array_certificate.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CodeSource::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CodeSource::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CodeSource::cast(obj : T) -> CodeSource? {
  @JniRuntime.cast(obj.as_jobject())
}
