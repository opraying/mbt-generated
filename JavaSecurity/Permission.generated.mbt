///|
/// Docs: <https://developer.android.com/reference/java/security/Permission>
/// java: java.security.Permission
pub struct Permission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Permission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Permission with fn from_jobject(obj) {
  Permission(obj)
}

///|
pub impl @JniRuntime.JavaObject for Permission with fn static_class_name() {
  Some(b"java/security/Permission")
}

///|
pub impl Eq for Permission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Permission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Permission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Permission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Permission with Eq::{equal, not_equal}

///|
pub extend Permission with Hash::{hash_combine, hash}

///|
pub extend Permission with Show::{output, to_string}

///|
pub impl @debug.Debug for Permission with fn to_repr(self) {
  @debug.Repr::opaque_("Permission", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Permission with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermission {
  fn as_permission(Self) -> Permission
}

///|
pub impl IsPermission for Permission with fn as_permission(self) {
  self
}

///|
pub extend Permission with IsPermission::{as_permission}

///|
pub fn Permission::as_serializable(self : Permission) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Permission::as_object(self : Permission) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGuard for Permission with fn as_guard(self) {
  Guard::from_jobject(self.0)
}

///|
pub extend Permission with IsGuard::{as_guard}

///|
let m_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"getActions", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getActions()>
pub fn Permission::actions(self : Permission) -> String? {
  let value = m_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_permission__check_guard : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"checkGuard", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#checkGuard(java.lang.Object)>
pub fn Permission::check_guard(
  self : Permission,
  object : @JniRuntime.JObject,
) -> Unit {
  m_permission__check_guard.invoke_void_obj(self.0, object.as_jobject())
}

///|
let m_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"implies", b"(Ljava/security/Permission;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#implies(java.security.Permission)>
pub fn[T : IsPermission] Permission::implies(
  self : Permission,
  arg0 : T,
) -> Bool {
  let value = m_permission__implies.invoke_bool_obj(
    self.0,
    arg0.as_permission().as_jobject(),
  )
  value
}

///|
let m_permission__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn Permission::name(self : Permission) -> String? {
  let value = m_permission__name.invoke_string_0(self.0)
  value
}

///|
let m_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#Permission(java.lang.String)>
pub fn Permission::new(name : String) -> Permission {
  let args = m_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_permission__new.invoke_new(args)
  args.drop_locals()
  m_permission__new.release_args()
  match made {
    Some(obj) => Permission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Permission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission__new_permission_collection : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permission", b"newPermissionCollection", b"()Ljava/security/PermissionCollection;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn Permission::new_permission_collection(
  self : Permission,
) -> PermissionCollection? {
  let value = m_permission__new_permission_collection.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PermissionCollection::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Permission::cast(obj : T) -> Permission? {
  @JniRuntime.cast(obj.as_jobject())
}
