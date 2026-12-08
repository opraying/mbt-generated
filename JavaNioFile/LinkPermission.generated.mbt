///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkPermission>
/// java: java.nio.file.LinkPermission
pub struct LinkPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkPermission with fn from_jobject(obj) {
  LinkPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkPermission with fn static_class_name() {
  Some(b"java/nio/file/LinkPermission")
}

///|
pub impl Eq for LinkPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkPermission with Eq::{equal, not_equal}

///|
pub extend LinkPermission with Hash::{hash_combine, hash}

///|
pub extend LinkPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LinkPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LinkPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkPermission {
  fn as_link_permission(Self) -> LinkPermission
}

///|
pub impl IsLinkPermission for LinkPermission with fn as_link_permission(self) {
  self
}

///|
pub extend LinkPermission with IsLinkPermission::{as_link_permission}

///|
pub impl @JavaIo.IsSerializable for LinkPermission with fn as_serializable(self) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend LinkPermission with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for LinkPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkPermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for LinkPermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend LinkPermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for LinkPermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend LinkPermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for LinkPermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend LinkPermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_link_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/LinkPermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkPermission#LinkPermission(java.lang.String)>
pub fn LinkPermission::new(name : String) -> LinkPermission {
  let args = m_link_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_link_permission__new.invoke_new(args)
  args.drop_locals()
  m_link_permission__new.release_args()
  match made {
    Some(obj) => LinkPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_link_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/nio/file/LinkPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/nio/file/LinkPermission#LinkPermission(java.lang.String,%20java.lang.String)>
pub fn LinkPermission::new_string(
  name : String,
  actions : String,
) -> LinkPermission {
  let args = m_link_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_link_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_link_permission__new_string.release_args()
  match made {
    Some(obj) => LinkPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LinkPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkPermission::cast(
  obj : T,
) -> LinkPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] LinkPermission::implies(
  self : LinkPermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn LinkPermission::actions(self : LinkPermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn LinkPermission::name(self : LinkPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn LinkPermission::new_permission_collection(
  self : LinkPermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
