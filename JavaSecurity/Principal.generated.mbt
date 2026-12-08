///|
/// Docs: <https://developer.android.com/reference/java/security/Principal>
/// java: java.security.Principal
pub struct Principal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Principal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Principal with fn from_jobject(obj) {
  Principal(obj)
}

///|
pub impl @JniRuntime.JavaObject for Principal with fn static_class_name() {
  Some(b"java/security/Principal")
}

///|
pub impl Eq for Principal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Principal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Principal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Principal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Principal with Eq::{equal, not_equal}

///|
pub extend Principal with Hash::{hash_combine, hash}

///|
pub extend Principal with Show::{output, to_string}

///|
pub impl @debug.Debug for Principal with fn to_repr(self) {
  @debug.Repr::opaque_("Principal", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Principal with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrincipal {
  fn as_principal(Self) -> Principal
}

///|
pub impl IsPrincipal for Principal with fn as_principal(self) {
  self
}

///|
pub extend Principal with IsPrincipal::{as_principal}

///|
pub fn Principal::as_object(self : Principal) -> @JniRuntime.JObject {
  self.0
}

///|
let m_principal__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Principal", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#equals(java.lang.Object)>
pub fn Principal::equals(self : Principal, arg0 : @JniRuntime.JObject) -> Bool {
  let value = m_principal__equals.invoke_bool_obj(self.0, arg0.as_jobject())
  value
}

///|
let m_principal__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Principal", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#hashCode()>
pub fn Principal::hash_code(self : Principal) -> Int32 {
  let value = m_principal__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_principal__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Principal", b"implies", b"(Ljavax/security/auth/Subject;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#implies(javax.security.auth.Subject)>
pub fn[T : @JavaxSecurityAuth.IsSubject] Principal::implies(
  self : Principal,
  subject : T,
) -> Bool {
  let value = m_principal__implies.invoke_bool_obj(
    self.0,
    subject.as_subject().as_jobject(),
  )
  value
}

///|
let m_principal__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Principal", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#getName()>
pub fn Principal::name(self : Principal) -> String? {
  let value = m_principal__name.invoke_string_0(self.0)
  value
}

///|
let m_principal__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Principal", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#toString()>
pub fn Principal::to_string_(self : Principal) -> String? {
  let value = m_principal__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Principal::cast(obj : T) -> Principal? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `java.security.Principal.getName`.
pub fn Principal::implement(
  name : () -> String? raise?,
) -> Principal raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"java/security/Principal"], (
    __sig,
    _args,
  ) => {
    if __sig == "getName()Ljava/lang/String;" {
      match name() {
        None => None
        Some(__s) => @JniRuntime.jstring(__s)
      }
    } else {
      None
    }
  })
  Principal::from_jobject(__proxy)
}
