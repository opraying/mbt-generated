///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection>
/// java: java.security.PermissionCollection
pub struct PermissionCollection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionCollection with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionCollection with fn from_jobject(
  obj,
) {
  PermissionCollection(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionCollection with fn static_class_name() {
  Some(b"java/security/PermissionCollection")
}

///|
pub impl Eq for PermissionCollection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionCollection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionCollection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionCollection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionCollection with Eq::{equal, not_equal}

///|
pub extend PermissionCollection with Hash::{hash_combine, hash}

///|
pub extend PermissionCollection with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionCollection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PermissionCollection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionCollection with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionCollection {
  fn as_permission_collection(Self) -> PermissionCollection
}

///|
pub impl IsPermissionCollection for PermissionCollection with fn as_permission_collection(
  self,
) {
  self
}

///|
pub extend PermissionCollection with IsPermissionCollection::{
  as_permission_collection,
}

///|
pub fn PermissionCollection::as_serializable(
  self : PermissionCollection,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn PermissionCollection::as_object(
  self : PermissionCollection,
) -> @JniRuntime.JObject {
  self.0
}

///|
let m_permission_collection__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"add", b"(Ljava/security/Permission;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#add(java.security.Permission)>
pub fn[T : IsPermission] PermissionCollection::add(
  self : PermissionCollection,
  arg0 : T,
) -> Unit {
  m_permission_collection__add.invoke_void_obj(
    self.0,
    arg0.as_permission().as_jobject(),
  )
}

///|
let m_permission_collection__elements : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"elements", b"()Ljava/util/Enumeration;",
  false,
)

///|
/// signature: ()Ljava/util/Enumeration<Ljava/security/Permission;>;
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#elements()>
pub fn PermissionCollection::elements(
  self : PermissionCollection,
) -> @JniRuntime.JObject? {
  let value = m_permission_collection__elements.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_permission_collection__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"implies", b"(Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#implies(java.security.Permission)>
pub fn[T : IsPermission] PermissionCollection::implies(
  self : PermissionCollection,
  arg0 : T,
) -> Bool {
  let value = m_permission_collection__implies.invoke_bool_obj(
    self.0,
    arg0.as_permission().as_jobject(),
  )
  value
}

///|
let m_permission_collection__is_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"isReadOnly", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#isReadOnly()>
pub fn PermissionCollection::is_read_only(self : PermissionCollection) -> Bool {
  let value = m_permission_collection__is_read_only.invoke_bool_0(self.0)
  value
}

///|
let m_permission_collection__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#PermissionCollection()>
pub fn PermissionCollection::new() -> PermissionCollection {
  let made = m_permission_collection__new.invoke_new_0()
  match made {
    Some(obj) => PermissionCollection::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PermissionCollection::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_permission_collection__set_read_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/PermissionCollection", b"setReadOnly", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/PermissionCollection#setReadOnly()>
pub fn PermissionCollection::set_read_only(self : PermissionCollection) -> Unit {
  m_permission_collection__set_read_only.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionCollection::cast(
  obj : T,
) -> PermissionCollection? {
  @JniRuntime.cast(obj.as_jobject())
}
