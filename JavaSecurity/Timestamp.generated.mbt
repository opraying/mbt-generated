///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp>
/// java: java.security.Timestamp
pub struct Timestamp(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Timestamp with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Timestamp with fn from_jobject(obj) {
  Timestamp(obj)
}

///|
pub impl @JniRuntime.JavaObject for Timestamp with fn static_class_name() {
  Some(b"java/security/Timestamp")
}

///|
pub impl Eq for Timestamp with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Timestamp with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Timestamp with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Timestamp with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Timestamp with Eq::{equal, not_equal}

///|
pub extend Timestamp with Hash::{hash_combine, hash}

///|
pub extend Timestamp with Show::{output, to_string}

///|
pub impl @debug.Debug for Timestamp with fn to_repr(self) {
  @debug.Repr::opaque_("Timestamp", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Timestamp with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimestamp {
  fn as_timestamp(Self) -> Timestamp
}

///|
pub impl IsTimestamp for Timestamp with fn as_timestamp(self) {
  self
}

///|
pub extend Timestamp with IsTimestamp::{as_timestamp}

///|
pub fn Timestamp::as_serializable(self : Timestamp) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Timestamp::as_object(self : Timestamp) -> @JniRuntime.JObject {
  self.0
}

///|
let m_timestamp__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#equals(java.lang.Object)>
pub fn Timestamp::equals(self : Timestamp, obj : @JniRuntime.JObject) -> Bool {
  let value = m_timestamp__equals.invoke_bool_obj(self.0, obj.as_jobject())
  value
}

///|
let m_timestamp__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#hashCode()>
pub fn Timestamp::hash_code(self : Timestamp) -> Int32 {
  let value = m_timestamp__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_timestamp__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"<init>", b"(Ljava/util/Date;Ljava/security/cert/CertPath;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#Timestamp(java.util.Date,%20java.security.cert.CertPath)>
pub fn[T : @JavaSecurityCert.IsCertPath] Timestamp::new(
  timestamp : @JniRuntime.JObject,
  signer_cert_path : T,
) -> Timestamp {
  let args = m_timestamp__new.borrow_args(2)
  let held0 = timestamp.as_jobject()
  args.set_obj(0, held0)
  let held1 = signer_cert_path.as_cert_path().as_jobject()
  args.set_obj(1, held1)
  let made = m_timestamp__new.invoke_new(args)
  m_timestamp__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Timestamp::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Timestamp::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timestamp__signer_cert_path : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"getSignerCertPath", b"()Ljava/security/cert/CertPath;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#getSignerCertPath()>
pub fn Timestamp::signer_cert_path(
  self : Timestamp,
) -> @JavaSecurityCert.CertPath? {
  let value = m_timestamp__signer_cert_path.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaSecurityCert.CertPath::from_jobject(obj))
  }
}

///|
let m_timestamp__timestamp : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"getTimestamp", b"()Ljava/util/Date;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#getTimestamp()>
pub fn Timestamp::timestamp(self : Timestamp) -> @JniRuntime.JObject? {
  let value = m_timestamp__timestamp.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_timestamp__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Timestamp", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Timestamp#toString()>
pub fn Timestamp::to_string_(self : Timestamp) -> String? {
  let value = m_timestamp__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Timestamp::cast(obj : T) -> Timestamp? {
  @JniRuntime.cast(obj.as_jobject())
}
