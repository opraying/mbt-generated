///|
/// Docs: <https://developer.android.com/reference/java/io/SerializablePermission>
/// java: java.io.SerializablePermission
pub struct SerializablePermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SerializablePermission with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SerializablePermission with fn from_jobject(
  obj,
) {
  SerializablePermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for SerializablePermission with fn static_class_name() {
  Some(b"java/io/SerializablePermission")
}

///|
pub impl Eq for SerializablePermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SerializablePermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SerializablePermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SerializablePermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SerializablePermission with Eq::{equal, not_equal}

///|
pub extend SerializablePermission with Hash::{hash_combine, hash}

///|
pub extend SerializablePermission with Show::{output, to_string}

///|
pub impl @debug.Debug for SerializablePermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SerializablePermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SerializablePermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsSerializablePermission {
  fn as_serializable_permission(Self) -> SerializablePermission
}

///|
pub impl IsSerializablePermission for SerializablePermission with fn as_serializable_permission(
  self,
) {
  self
}

///|
pub extend SerializablePermission with IsSerializablePermission::{
  as_serializable_permission,
}

///|
pub impl IsSerializable for SerializablePermission with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend SerializablePermission with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for SerializablePermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SerializablePermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for SerializablePermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend SerializablePermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for SerializablePermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend SerializablePermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for SerializablePermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend SerializablePermission with @JavaSecurity.IsPermission::{
  as_permission,
}

///|
let m_serializable_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SerializablePermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SerializablePermission#SerializablePermission(java.lang.String)>
pub fn SerializablePermission::new(name : String) -> SerializablePermission {
  let args = m_serializable_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_serializable_permission__new.invoke_new(args)
  args.drop_locals()
  m_serializable_permission__new.release_args()
  match made {
    Some(obj) => SerializablePermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SerializablePermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_serializable_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SerializablePermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SerializablePermission#SerializablePermission(java.lang.String,%20java.lang.String)>
pub fn SerializablePermission::new_string(
  name : String,
  actions : String,
) -> SerializablePermission {
  let args = m_serializable_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_serializable_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_serializable_permission__new_string.release_args()
  match made {
    Some(obj) => SerializablePermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SerializablePermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SerializablePermission::cast(
  obj : T,
) -> SerializablePermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] SerializablePermission::implies(
  self : SerializablePermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn SerializablePermission::actions(
  self : SerializablePermission,
) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn SerializablePermission::name(self : SerializablePermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn SerializablePermission::new_permission_collection(
  self : SerializablePermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
