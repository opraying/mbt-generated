///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission>
/// java: java.security.UnresolvedPermission
pub struct UnresolvedPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UnresolvedPermission with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UnresolvedPermission with fn from_jobject(
  obj,
) {
  UnresolvedPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for UnresolvedPermission with fn static_class_name() {
  Some(b"java/security/UnresolvedPermission")
}

///|
pub impl Eq for UnresolvedPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UnresolvedPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UnresolvedPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UnresolvedPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UnresolvedPermission with Eq::{equal, not_equal}

///|
pub extend UnresolvedPermission with Hash::{hash_combine, hash}

///|
pub extend UnresolvedPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for UnresolvedPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UnresolvedPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UnresolvedPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsUnresolvedPermission {
  fn as_unresolved_permission(Self) -> UnresolvedPermission
}

///|
pub impl IsUnresolvedPermission for UnresolvedPermission with fn as_unresolved_permission(
  self,
) {
  self
}

///|
pub extend UnresolvedPermission with IsUnresolvedPermission::{
  as_unresolved_permission,
}

///|
pub fn UnresolvedPermission::as_serializable(
  self : UnresolvedPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn UnresolvedPermission::as_object(
  self : UnresolvedPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGuard for UnresolvedPermission with fn as_guard(self) {
  Guard::from_jobject(self.0)
}

///|
pub extend UnresolvedPermission with IsGuard::{as_guard}

///|
pub impl IsPermission for UnresolvedPermission with fn as_permission(self) {
  Permission::from_jobject(self.0)
}

///|
pub extend UnresolvedPermission with IsPermission::{as_permission}

///|
let m_unresolved_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"getActions", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#getActions()>
pub fn UnresolvedPermission::actions(self : UnresolvedPermission) -> String? {
  let value = m_unresolved_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_unresolved_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"implies", b"(Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#implies(java.security.Permission)>
pub fn[T : IsPermission] UnresolvedPermission::implies(
  self : UnresolvedPermission,
  p : T,
) -> Bool {
  let value = m_unresolved_permission__implies.invoke_bool_obj(
    self.0,
    p.as_permission().as_jobject(),
  )
  value
}

///|
let m_unresolved_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/security/cert/Certificate;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#UnresolvedPermission(java.lang.String,%20java.lang.String,%20java.lang.String,%20java.security.cert.Certificate[])>
pub fn UnresolvedPermission::new(
  type_ : String,
  name : String,
  actions : String,
  certs : @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate],
) -> UnresolvedPermission {
  let args = m_unresolved_permission__new.borrow_args(4)
  args.set_string(0, type_)
  args.set_string(1, name)
  args.set_string(2, actions)
  let held3 = certs.as_jobject()
  args.set_obj(3, held3)
  let made = m_unresolved_permission__new.invoke_new(args)
  args.drop_locals()
  m_unresolved_permission__new.release_args()
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => UnresolvedPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UnresolvedPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_unresolved_permission__unresolved_actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"getUnresolvedActions", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#getUnresolvedActions()>
pub fn UnresolvedPermission::unresolved_actions(
  self : UnresolvedPermission,
) -> String? {
  let value = m_unresolved_permission__unresolved_actions.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_unresolved_permission__unresolved_certs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"getUnresolvedCerts", b"()[Ljava/security/cert/Certificate;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#getUnresolvedCerts()>
pub fn UnresolvedPermission::unresolved_certs(
  self : UnresolvedPermission,
) -> @JniRuntime.JObjectArray[@JavaSecurityCert.Certificate]? {
  let value = m_unresolved_permission__unresolved_certs.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_unresolved_permission__unresolved_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"getUnresolvedName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#getUnresolvedName()>
pub fn UnresolvedPermission::unresolved_name(
  self : UnresolvedPermission,
) -> String? {
  let value = m_unresolved_permission__unresolved_name.invoke_string_0(self.0)
  value
}

///|
let m_unresolved_permission__unresolved_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/UnresolvedPermission", b"getUnresolvedType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/UnresolvedPermission#getUnresolvedType()>
pub fn UnresolvedPermission::unresolved_type(
  self : UnresolvedPermission,
) -> String? {
  let value = m_unresolved_permission__unresolved_type.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] UnresolvedPermission::cast(
  obj : T,
) -> UnresolvedPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#checkGuard(java.lang.Object)>
pub fn UnresolvedPermission::check_guard(
  self : UnresolvedPermission,
  object : @JniRuntime.JObject,
) -> Unit {
  self.as_permission().check_guard(object)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn UnresolvedPermission::name(self : UnresolvedPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn UnresolvedPermission::new_permission_collection(
  self : UnresolvedPermission,
) -> PermissionCollection? {
  self.as_permission().new_permission_collection()
}
