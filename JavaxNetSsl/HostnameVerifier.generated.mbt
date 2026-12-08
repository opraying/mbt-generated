///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HostnameVerifier>
/// java: javax.net.ssl.HostnameVerifier
pub struct HostnameVerifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HostnameVerifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HostnameVerifier with fn from_jobject(obj) {
  HostnameVerifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for HostnameVerifier with fn static_class_name() {
  Some(b"javax/net/ssl/HostnameVerifier")
}

///|
pub impl Eq for HostnameVerifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HostnameVerifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HostnameVerifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HostnameVerifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HostnameVerifier with Eq::{equal, not_equal}

///|
pub extend HostnameVerifier with Hash::{hash_combine, hash}

///|
pub extend HostnameVerifier with Show::{output, to_string}

///|
pub impl @debug.Debug for HostnameVerifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HostnameVerifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HostnameVerifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsHostnameVerifier {
  fn as_hostname_verifier(Self) -> HostnameVerifier
}

///|
pub impl IsHostnameVerifier for HostnameVerifier with fn as_hostname_verifier(
  self,
) {
  self
}

///|
pub extend HostnameVerifier with IsHostnameVerifier::{as_hostname_verifier}

///|
pub impl @JavaLang.IsObject for HostnameVerifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HostnameVerifier with @JavaLang.IsObject::{as_object}

///|
let m_hostname_verifier__verify : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/net/ssl/HostnameVerifier", b"verify", b"(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/net/ssl/HostnameVerifier#verify(java.lang.String,%20javax.net.ssl.SSLSession)>
pub fn[T : IsSSLSession] HostnameVerifier::verify(
  self : HostnameVerifier,
  arg0 : String,
  arg1 : T,
) -> Bool {
  let args = m_hostname_verifier__verify.borrow_args(2)
  args.set_string(0, arg0)
  let held1 = arg1.as_ssl_session().as_jobject()
  args.set_obj(1, held1)
  let value = m_hostname_verifier__verify.invoke_bool(self.0, args)
  args.drop_locals()
  m_hostname_verifier__verify.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] HostnameVerifier::cast(
  obj : T,
) -> HostnameVerifier? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `javax.net.ssl.HostnameVerifier.verify`.
pub fn HostnameVerifier::implement(
  verify : (String?, SSLSession?) -> Bool raise?,
) -> HostnameVerifier raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"javax/net/ssl/HostnameVerifier"], (
    __sig,
    __args,
  ) => {
    if __sig == "verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z" &&
      __args.length() >= 2 {
      let __a0 : String? = match __args[0] {
        None => None
        Some(obj) => Some(obj.as_string())
      }
      let __a1 : SSLSession? = match __args[1] {
        None => None
        Some(obj) => Some(SSLSession::from_jobject(obj))
      }
      Some(@JniRuntime.box_bool(verify(__a0, __a1)))
    } else {
      None
    }
  })
  HostnameVerifier::from_jobject(__proxy)
}
