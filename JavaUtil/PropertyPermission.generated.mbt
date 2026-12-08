///|
/// Legacy security code; do not use.
/// Docs: <https://developer.android.com/reference/java/util/PropertyPermission>
/// java: java.util.PropertyPermission
pub struct PropertyPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PropertyPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PropertyPermission with fn from_jobject(obj) {
  PropertyPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for PropertyPermission with fn static_class_name() {
  Some(b"java/util/PropertyPermission")
}

///|
pub impl Eq for PropertyPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PropertyPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PropertyPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PropertyPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PropertyPermission with Eq::{equal, not_equal}

///|
pub extend PropertyPermission with Hash::{hash_combine, hash}

///|
pub extend PropertyPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for PropertyPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PropertyPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PropertyPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsPropertyPermission {
  fn as_property_permission(Self) -> PropertyPermission
}

///|
pub impl IsPropertyPermission for PropertyPermission with fn as_property_permission(
  self,
) {
  self
}

///|
pub extend PropertyPermission with IsPropertyPermission::{
  as_property_permission,
}

///|
pub impl @JavaIo.IsSerializable for PropertyPermission with fn as_serializable(
  self,
) {
  @JavaIo.Serializable::from_jobject(self.0)
}

///|
pub extend PropertyPermission with @JavaIo.IsSerializable::{as_serializable}

///|
pub impl @JavaLang.IsObject for PropertyPermission with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PropertyPermission with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaSecurity.IsBasicPermission for PropertyPermission with fn as_basic_permission(
  self,
) {
  @JavaSecurity.BasicPermission::from_jobject(self.0)
}

///|
pub extend PropertyPermission with @JavaSecurity.IsBasicPermission::{
  as_basic_permission,
}

///|
pub impl @JavaSecurity.IsGuard for PropertyPermission with fn as_guard(self) {
  @JavaSecurity.Guard::from_jobject(self.0)
}

///|
pub extend PropertyPermission with @JavaSecurity.IsGuard::{as_guard}

///|
pub impl @JavaSecurity.IsPermission for PropertyPermission with fn as_permission(
  self,
) {
  @JavaSecurity.Permission::from_jobject(self.0)
}

///|
pub extend PropertyPermission with @JavaSecurity.IsPermission::{as_permission}

///|
let m_property_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/util/PropertyPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/util/PropertyPermission#PropertyPermission(java.lang.String,%20java.lang.String)>
pub fn PropertyPermission::new(
  name : String,
  actions : String,
) -> PropertyPermission {
  let args = m_property_permission__new.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_property_permission__new.invoke_new(args)
  args.drop_locals()
  m_property_permission__new.release_args()
  match made {
    Some(obj) => PropertyPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PropertyPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PropertyPermission::cast(
  obj : T,
) -> PropertyPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : @JavaSecurity.IsPermission] PropertyPermission::implies(
  self : PropertyPermission,
  p : T,
) -> Bool {
  self.as_basic_permission().implies(p)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn PropertyPermission::actions(self : PropertyPermission) -> String? {
  self.as_basic_permission().actions()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn PropertyPermission::name(self : PropertyPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn PropertyPermission::new_permission_collection(
  self : PropertyPermission,
) -> @JavaSecurity.PermissionCollection? {
  self.as_permission().new_permission_collection()
}
