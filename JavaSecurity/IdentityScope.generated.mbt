///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope>
/// java: java.security.IdentityScope
pub struct IdentityScope(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IdentityScope with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IdentityScope with fn from_jobject(obj) {
  IdentityScope(obj)
}

///|
pub impl @JniRuntime.JavaObject for IdentityScope with fn static_class_name() {
  Some(b"java/security/IdentityScope")
}

///|
pub impl Eq for IdentityScope with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IdentityScope with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IdentityScope with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IdentityScope with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IdentityScope with Eq::{equal, not_equal}

///|
pub extend IdentityScope with Hash::{hash_combine, hash}

///|
pub extend IdentityScope with Show::{output, to_string}

///|
pub impl @debug.Debug for IdentityScope with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IdentityScope",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IdentityScope with @debug.Debug::{to_repr}

///|
pub(open) trait IsIdentityScope {
  fn as_identity_scope(Self) -> IdentityScope
}

///|
pub impl IsIdentityScope for IdentityScope with fn as_identity_scope(self) {
  self
}

///|
pub extend IdentityScope with IsIdentityScope::{as_identity_scope}

///|
pub fn IdentityScope::as_serializable(
  self : IdentityScope,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn IdentityScope::as_object(self : IdentityScope) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsIdentity for IdentityScope with fn as_identity(self) {
  Identity::from_jobject(self.0)
}

///|
pub extend IdentityScope with IsIdentity::{as_identity}

///|
pub impl IsPrincipal for IdentityScope with fn as_principal(self) {
  Principal::from_jobject(self.0)
}

///|
pub extend IdentityScope with IsPrincipal::{as_principal}

///|
let m_identity_scope__add_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"addIdentity", b"(Ljava/security/Identity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#addIdentity(java.security.Identity)>
pub fn[T : IsIdentity] IdentityScope::add_identity(
  self : IdentityScope,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_identity_scope__add_identity.invoke_void_obj(
    self.0,
    arg0.as_identity().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_identity_scope__get_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"getIdentity", b"(Ljava/lang/String;)Ljava/security/Identity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#getIdentity(java.lang.String)>
pub fn IdentityScope::get_identity(
  self : IdentityScope,
  arg0 : String,
) -> Identity? {
  let args = m_identity_scope__get_identity.borrow_args(1)
  args.set_string(0, arg0)
  let value = m_identity_scope__get_identity.invoke_obj(self.0, args)
  args.drop_locals()
  m_identity_scope__get_identity.release_args()
  match value {
    None => None
    Some(obj) => Some(Identity::from_jobject(obj))
  }
}

///|
let m_identity_scope__get_identity_principal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"getIdentity", b"(Ljava/security/Principal;)Ljava/security/Identity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#getIdentity(java.security.Principal)>
pub fn[T : IsPrincipal] IdentityScope::get_identity_principal(
  self : IdentityScope,
  principal : T,
) -> Identity? {
  let value = m_identity_scope__get_identity_principal.invoke_obj_obj(
    self.0,
    principal.as_principal().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Identity::from_jobject(obj))
  }
}

///|
let m_identity_scope__get_identity_public_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"getIdentity", b"(Ljava/security/PublicKey;)Ljava/security/Identity;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#getIdentity(java.security.PublicKey)>
pub fn[T : IsPublicKey] IdentityScope::get_identity_public_key(
  self : IdentityScope,
  arg0 : T,
) -> Identity? {
  let value = m_identity_scope__get_identity_public_key.invoke_obj_obj(
    self.0,
    arg0.as_public_key().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(Identity::from_jobject(obj))
  }
}

///|
let m_identity_scope__identities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"identities", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/security/Identity;>;
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#identities()>
pub fn IdentityScope::identities(self : IdentityScope) -> @JniRuntime.JObject? {
  let value = m_identity_scope__identities.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_identity_scope__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#IdentityScope()>
pub fn IdentityScope::new() -> IdentityScope {
  let made = m_identity_scope__new.invoke_new_0()
  match made {
    Some(obj) => IdentityScope::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IdentityScope::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity_scope__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#IdentityScope(java.lang.String)>
pub fn IdentityScope::new_string(name : String) -> IdentityScope {
  let args = m_identity_scope__new_string.borrow_args(1)
  args.set_string(0, name)
  let made = m_identity_scope__new_string.invoke_new(args)
  args.drop_locals()
  m_identity_scope__new_string.release_args()
  match made {
    Some(obj) => IdentityScope::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IdentityScope::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_identity_scope__new_string_identity_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"<init>", b"(Ljava/lang/String;Ljava/security/IdentityScope;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#IdentityScope(java.lang.String,%20java.security.IdentityScope)>
pub fn[T : IsIdentityScope] IdentityScope::new_string_identity_scope(
  name : String,
  scope : T,
) -> IdentityScope raise @JniRuntime.JniError {
  let args = m_identity_scope__new_string_identity_scope.borrow_args(2)
  args.set_string(0, name)
  let held1 = scope.as_identity_scope().as_jobject()
  args.set_obj(1, held1)
  let made = m_identity_scope__new_string_identity_scope.invoke_new(args)
  args.drop_locals()
  m_identity_scope__new_string_identity_scope.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => IdentityScope::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_identity_scope__remove_identity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"removeIdentity", b"(Ljava/security/Identity;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#removeIdentity(java.security.Identity)>
pub fn[T : IsIdentity] IdentityScope::remove_identity(
  self : IdentityScope,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  m_identity_scope__remove_identity.invoke_void_obj(
    self.0,
    arg0.as_identity().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_identity_scope__set_system_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"setSystemScope", b"(Ljava/security/IdentityScope;)V",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#setSystemScope(java.security.IdentityScope)>
pub fn[T : IsIdentityScope] IdentityScope::set_system_scope(scope : T) -> Unit {
  m_identity_scope__set_system_scope.invoke_static_void_obj(
    scope.as_identity_scope().as_jobject(),
  )
}

///|
let m_identity_scope__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#size()>
pub fn IdentityScope::size(self : IdentityScope) -> Int32 {
  let value = m_identity_scope__size.invoke_i32_0(self.0)
  value
}

///|
let m_identity_scope__system_scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"getSystemScope", b"()Ljava/security/IdentityScope;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#getSystemScope()>
pub fn IdentityScope::system_scope() -> IdentityScope? {
  let value = m_identity_scope__system_scope.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(IdentityScope::from_jobject(obj))
  }
}

///|
let m_identity_scope__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/IdentityScope", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/IdentityScope#toString()>
pub fn IdentityScope::to_string_(self : IdentityScope) -> String? {
  let value = m_identity_scope__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] IdentityScope::cast(
  obj : T,
) -> IdentityScope? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getName()>
pub fn IdentityScope::name(self : IdentityScope) -> String? {
  self.as_identity().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getScope()>
pub fn IdentityScope::scope(self : IdentityScope) -> IdentityScope? {
  self.as_identity().scope()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getPublicKey()>
pub fn IdentityScope::public_key(self : IdentityScope) -> PublicKey? {
  self.as_identity().public_key()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setPublicKey(java.security.PublicKey)>
pub fn[T : IsPublicKey] IdentityScope::set_public_key(
  self : IdentityScope,
  key : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().set_public_key(key)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#setInfo(java.lang.String)>
pub fn IdentityScope::set_info(self : IdentityScope, info : String) -> Unit {
  self.as_identity().set_info(info)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#getInfo()>
pub fn IdentityScope::info(self : IdentityScope) -> String? {
  self.as_identity().info()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#addCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] IdentityScope::add_certificate(
  self : IdentityScope,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().add_certificate(certificate)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#removeCertificate(java.security.Certificate)>
pub fn[T : IsCertificate] IdentityScope::remove_certificate(
  self : IdentityScope,
  certificate : T,
) -> Unit raise @JniRuntime.JniError {
  self.as_identity().remove_certificate(certificate)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#certificates()>
pub fn IdentityScope::certificates(
  self : IdentityScope,
) -> @JniRuntime.JObjectArray[Certificate]? {
  self.as_identity().certificates()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#equals(java.lang.Object)>
pub fn IdentityScope::equals(
  self : IdentityScope,
  identity : @JniRuntime.JObject,
) -> Bool {
  self.as_identity().equals(identity)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#identityEquals(java.security.Identity)>
pub fn[T : IsIdentity] IdentityScope::identity_equals(
  self : IdentityScope,
  identity : T,
) -> Bool {
  self.as_identity().identity_equals(identity)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#toString(boolean)>
pub fn IdentityScope::to_string_bool(
  self : IdentityScope,
  detailed : Bool,
) -> String? {
  self.as_identity().to_string_bool(detailed)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Identity#hashCode()>
pub fn IdentityScope::hash_code(self : IdentityScope) -> Int32 {
  self.as_identity().hash_code()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Principal#implies(javax.security.auth.Subject)>
pub fn[T : @JavaxSecurityAuth.IsSubject] IdentityScope::implies(
  self : IdentityScope,
  subject : T,
) -> Bool {
  self.as_principal().implies(subject)
}
