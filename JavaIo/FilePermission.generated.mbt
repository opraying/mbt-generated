///|
/// Docs: <https://developer.android.com/reference/java/io/FilePermission>
/// java: java.io.FilePermission
pub struct FilePermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilePermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilePermission with fn from_jobject(obj) {
  FilePermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilePermission with fn static_class_name() {
  Some(b"java/io/FilePermission")
}

///|
pub impl Eq for FilePermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilePermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilePermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilePermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilePermission with Eq::{equal, not_equal}

///|
pub extend FilePermission with Hash::{hash_combine, hash}

///|
pub extend FilePermission with Show::{output, to_string}

///|
pub impl @debug.Debug for FilePermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FilePermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FilePermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilePermission {
  fn as_file_permission(Self) -> FilePermission
}

///|
pub impl IsFilePermission for FilePermission with fn as_file_permission(self) {
  self
}

///|
pub extend FilePermission with IsFilePermission::{as_file_permission}

///|
pub impl IsSerializable for FilePermission with fn as_serializable(self) {
  Serializable::from_jobject(self.0)
}

///|
pub extend FilePermission with IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for FilePermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilePermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsGuard for FilePermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend FilePermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for FilePermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend FilePermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_file_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilePermission", b"getActions", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilePermission#getActions()>
pub fn FilePermission::actions(self : FilePermission) -> String? {
  let value = m_file_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_file_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilePermission", b"implies", b"(Ljava/security/Permission;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilePermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] FilePermission::implies(
  self : FilePermission,
  p : T,
) -> Bool {
  let value = m_file_permission__implies.invoke_bool_obj(
    self.0,
    p.as_permission().as_jobject(),
  )
  value
}

///|
let m_file_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilePermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilePermission#FilePermission(java.lang.String,%20java.lang.String)>
pub fn FilePermission::new(path : String, actions : String) -> FilePermission {
  let args = m_file_permission__new.borrow_args(2)
  args.set_string(0, path)
  args.set_string(1, actions)
  let made = m_file_permission__new.invoke_new(args)
  args.drop_locals()
  m_file_permission__new.release_args()
  match made {
    Some(obj) => FilePermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FilePermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] FilePermission::cast(
  obj : T,
) -> FilePermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn FilePermission::name(self : FilePermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn FilePermission::new_permission_collection(
  self : FilePermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
