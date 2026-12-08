///|
/// Docs: <https://developer.android.com/reference/java/security/Permissions>
/// java: java.security.Permissions
pub struct Permissions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Permissions with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Permissions with fn from_jobject(obj) {
  Permissions(obj)
}

///|
pub impl @JniRuntime.JavaObject for Permissions with fn static_class_name() {
  Some(b"java/security/Permissions")
}

///|
pub impl Eq for Permissions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Permissions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Permissions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Permissions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Permissions with Eq::{equal, not_equal}

///|
pub extend Permissions with Hash::{hash_combine, hash}

///|
pub extend Permissions with Show::{output, to_string}

///|
pub impl @debug.Debug for Permissions with fn to_repr(self) {
  @debug.Repr::opaque_("Permissions", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Permissions with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissions {
  fn as_permissions(Self) -> Permissions
}

///|
pub impl IsPermissions for Permissions with fn as_permissions(self) {
  self
}

///|
pub extend Permissions with IsPermissions::{as_permissions}

///|
pub fn Permissions::as_serializable(self : Permissions) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn Permissions::as_object(self : Permissions) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsPermissionCollection for Permissions with fn as_permission_collection(
  self,
) {
  PermissionCollection::from_jobject(self.0)
}

///|
pub extend Permissions with IsPermissionCollection::{as_permission_collection}

///|
let m_permissions__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permissions", b"add", b"(Ljava/security/Permission;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permissions#add(java.security.Permission)>
pub fn[T : IsPermission] Permissions::add(
  self : Permissions,
  permission : T,
) -> Unit {
  m_permissions__add.invoke_void_obj(
    self.0,
    permission.as_permission().as_jobject(),
  )
}

///|
let m_permissions__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permissions", b"elements", b"()Ljava/util/Enumeration;", false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/security/Permission;>;
/// Docs: <https://developer.android.com/reference/java/security/Permissions#elements()>
pub fn Permissions::elements(self : Permissions) -> @JniRuntime.JObject? {
  let value = m_permissions__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_permissions__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permissions", b"implies", b"(Ljava/security/Permission;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permissions#implies(java.security.Permission)>
pub fn[T : IsPermission] Permissions::implies(
  self : Permissions,
  permission : T,
) -> Bool {
  let value = m_permissions__implies.invoke_bool_obj(
    self.0,
    permission.as_permission().as_jobject(),
  )
  value
}

///|
let m_permissions__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/Permissions", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/Permissions#Permissions()>
pub fn Permissions::new() -> Permissions {
  let made = m_permissions__new.invoke_new_0()
  match made {
    Some(obj) => Permissions::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Permissions::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Permissions::cast(obj : T) -> Permissions? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#setReadOnly()>
pub fn Permissions::set_read_only(self : Permissions) -> Unit {
  self.as_permission_collection().set_read_only()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#isReadOnly()>
pub fn Permissions::is_read_only(self : Permissions) -> Bool {
  self.as_permission_collection().is_read_only()
}
