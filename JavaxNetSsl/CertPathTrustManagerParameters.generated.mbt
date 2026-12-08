///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/CertPathTrustManagerParameters>
/// java: javax.net.ssl.CertPathTrustManagerParameters
pub struct CertPathTrustManagerParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CertPathTrustManagerParameters with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CertPathTrustManagerParameters with fn from_jobject(
  obj,
) {
  CertPathTrustManagerParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for CertPathTrustManagerParameters with fn static_class_name() {
  Some(b"javax/net/ssl/CertPathTrustManagerParameters")
}

///|
pub impl Eq for CertPathTrustManagerParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CertPathTrustManagerParameters with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CertPathTrustManagerParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CertPathTrustManagerParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CertPathTrustManagerParameters with Eq::{equal, not_equal}

///|
pub extend CertPathTrustManagerParameters with Hash::{hash_combine, hash}

///|
pub extend CertPathTrustManagerParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for CertPathTrustManagerParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CertPathTrustManagerParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CertPathTrustManagerParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsCertPathTrustManagerParameters {
  fn as_cert_path_trust_manager_parameters(Self) -> CertPathTrustManagerParameters
}

///|
pub impl IsCertPathTrustManagerParameters for CertPathTrustManagerParameters with fn as_cert_path_trust_manager_parameters(
  self,
) {
  self
}

///|
pub extend CertPathTrustManagerParameters with IsCertPathTrustManagerParameters::{
  as_cert_path_trust_manager_parameters,
}

///|
pub impl @JavaLang.IsObject for CertPathTrustManagerParameters with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CertPathTrustManagerParameters with @JavaLang.IsObject::{as_object}

///|
pub impl IsManagerFactoryParameters for CertPathTrustManagerParameters with fn as_manager_factory_parameters(
  self,
) {
  ManagerFactoryParameters::from_jobject(self.0)
}

///|
pub extend CertPathTrustManagerParameters with IsManagerFactoryParameters::{
  as_manager_factory_parameters,
}

///|
let m_cert_path_trust_manager_parameters__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/CertPathTrustManagerParameters", b"<init>", b"(Ljava/security/cert/CertPathParameters;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/CertPathTrustManagerParameters#CertPathTrustManagerParameters(java.security.cert.CertPathParameters)>
pub fn[T : @JavaSecurityCert.IsCertPathParameters] CertPathTrustManagerParameters::new(
  parameters : T,
) -> CertPathTrustManagerParameters {
  let made = m_cert_path_trust_manager_parameters__new.invoke_new_obj(
    parameters.as_cert_path_parameters().as_jobject(),
  )
  match made {
    Some(obj) => CertPathTrustManagerParameters::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CertPathTrustManagerParameters::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cert_path_trust_manager_parameters__parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/CertPathTrustManagerParameters", b"getParameters", b"()Ljava/security/cert/CertPathParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/CertPathTrustManagerParameters#getParameters()>
pub fn CertPathTrustManagerParameters::parameters(
  self : CertPathTrustManagerParameters,
) -> @JavaSecurityCert.CertPathParameters? {
  let value = m_cert_path_trust_manager_parameters__parameters.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.CertPathParameters::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] CertPathTrustManagerParameters::cast(
  obj : T,
) -> CertPathTrustManagerParameters? {
  @JniRuntime.cast(obj.as_jobject())
}
