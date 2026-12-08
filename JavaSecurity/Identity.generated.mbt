///|
/// Docs: <https://developer.android.com/reference/java/security/Identity>
/// java: java.security.Identity
pub struct Identity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Identity with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Identity with fn from_jobject(obj) {
  Identity(obj)
}

///|
pub impl @JniRuntime.JavaObject for Identity with fn static_class_name() {
  Some(b"java/security/Identity")
}

///|
pub impl Eq for Identity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Identity with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Identity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Identity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Identity with Eq::{equal, not_equal}

///|
pub extend Identity with Hash::{hash_combine, hash}

///|
pub extend Identity with Show::{output, to_string}

///|
pub impl @debug.Debug for Identity with fn to_repr(self) {
  @debug.Repr::opaque_("Identity", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Identity with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdentity {
  fn as_identity(Self) -> Identity
}

///|
pub impl IsIdentity for Identity with fn as_identity(self) {
  self
}

///|
pub extend Identity with IsIdentity::{as_identity}

///|
pub fn Identity::as_serializable(self : Identity) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Identity::as_object(self : Identity) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsPrincipal for Identity with fn as_principal(self) {
  Principal::from_jobject(self.0)
}

///|
pub extend Identity with IsPrincipal::{as_principal}

///|
let m_identity__add_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"addCertificate", b"(Ljava/security/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#addCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] Identity::add_certificate(
  self : Identity,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  m_identity__add_certificate.invoke_void_obj(
    self.0,
    certificate.as_certificate().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_identity__certificates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"certificates", b"()[Ljava/security/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#certificates()>
pub fn Identity::certificates(
  self : Identity,
) -> @JniRuntime.JObjectArray[Certificate]? {
  let value = m_identity__certificates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_identity__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#equals(java.lang.Object)>
pub fn Identity::equals(
  self : Identity,
  identity : @JniRuntime.JObject,
) -> Bool {
  let value = m_identity__equals.invoke_bool_obj(self.0, identity.as_jobject())
  value
}

///|
let m_identity__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#hashCode()>
pub fn Identity::hash_code(self : Identity) -> Int32 {
  let value = m_identity__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_identity__identity_equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"identityEquals", b"(Ljava/security/Identity;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#identityEquals(java.security.Identity)>
pub fn[T : IsIdentity] Identity::identity_equals(
  self : Identity,
  identity : T,
) -> Bool {
  let value = m_identity__identity_equals.invoke_bool_obj(
    self.0,
    identity.as_identity().as_jobject(),
  )
  value
}

///|
let m_identity__info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"getInfo", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getInfo()>
pub fn Identity::info(self : Identity) -> String? {
  let value = m_identity__info.invoke_string_0(self.0)
  value
}

///|
let m_identity__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getName()>
pub fn Identity::name(self : Identity) -> String? {
  let value = m_identity__name.invoke_string_0(self.0)
  value
}

///|
let m_identity__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#Identity()>
pub fn Identity::new() -> Identity {
  let made = m_identity__new.invoke_new_0()
  match made {
    Some(obj) => Identity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Identity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#Identity(java.lang.String)>
pub fn Identity::new_string(name : String) -> Identity {
  let args = m_identity__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_identity__new_string.invoke_new(args)
  args.drop_locals()
  m_identity__new_string.release_args()
  match made {
    Some(obj) => Identity::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Identity::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity__new_string_identity_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"<init>", b"(Ljava/lang/String;Ljava/security/IdentityScope;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#Identity(java.lang.String,%20java.security.IdentityScope)>
pub fn[T : IsIdentityScope] Identity::new_string_identity_scope(
  name : String,
  scope : T,
) -> Identity raise @JniRuntime.JniError {
  let args = m_identity__new_string_identity_scope.borrow_args(2)
  args.set_string(0, name)
  let held1 = scope.as_identity_scope().as_jobject()
  args.set_obj(1, held1)
  let made = m_identity__new_string_identity_scope.invoke_new(args)
  args.drop_locals()
  m_identity__new_string_identity_scope.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Identity::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_identity__public_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"getPublicKey", b"()Ljava/security/PublicKey;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getPublicKey()>
pub fn Identity::public_key(self : Identity) -> PublicKey? {
  let value = m_identity__public_key.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PublicKey::from_jobject(obj))
  }
}

///|
let m_identity__remove_certificate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"removeCertificate", b"(Ljava/security/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#removeCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] Identity::remove_certificate(
  self : Identity,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  m_identity__remove_certificate.invoke_void_obj(
    self.0,
    certificate.as_certificate().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_identity__scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"getScope", b"()Ljava/security/IdentityScope;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getScope()>
pub fn Identity::scope(self : Identity) -> IdentityScope? {
  let value = m_identity__scope.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(IdentityScope::from_jobject(obj))
  }
}

///|
let m_identity__set_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"setInfo", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setInfo(java.lang.String)>
pub fn Identity::set_info(self : Identity, info : String) -> Unit {
  let args = m_identity__set_info.borrow_args(1)
  args.set_string(0, info)
  m_identity__set_info.invoke_void(self.0, args)
  args.drop_locals()
  m_identity__set_info.release_args()
}

///|
let m_identity__set_public_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"setPublicKey", b"(Ljava/security/PublicKey;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setPublicKey(java.security.PublicKey)>
pub fn[T : IsPublicKey] Identity::set_public_key(
  self : Identity,
  key : T,
) -> Unit raise @JniRuntime.JniError {
  m_identity__set_public_key.invoke_void_obj(
    self.0,
    key.as_public_key().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_identity__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#toString()>
pub fn Identity::to_string_(self : Identity) -> String? {
  let value = m_identity__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_identity__to_string_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Identity", b"toString", b"(Z)Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#toString(boolean)>
pub fn Identity::to_string_bool(self : Identity, detailed : Bool) -> String? {
  let args = m_identity__to_string_bool.borrow_args(1)
  args.set_bool(0, detailed)
  let value = m_identity__to_string_bool.invoke_string(self.0, args)
  m_identity__to_string_bool.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Identity::cast(obj : T) -> Identity? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#implies(javax.security.auth.Subject)>
pub fn[T : @JavaxSecurityAuth.IsSubject] Identity::implies(
  self : Identity,
  subject : T,
) -> Bool {
  self.as_principal().implies(subject)
}
