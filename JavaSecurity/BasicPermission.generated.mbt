///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission>
/// java: java.security.BasicPermission
pub struct BasicPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BasicPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BasicPermission with fn from_jobject(obj) {
  BasicPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for BasicPermission with fn static_class_name() {
  Some(b"java/security/BasicPermission")
}

///|
pub impl Eq for BasicPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BasicPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BasicPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BasicPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BasicPermission with Eq::{equal, not_equal}

///|
pub extend BasicPermission with Hash::{hash_combine, hash}

///|
pub extend BasicPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for BasicPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BasicPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BasicPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsBasicPermission {
  fn as_basic_permission(Self) -> BasicPermission
}

///|
pub impl IsBasicPermission for BasicPermission with fn as_basic_permission(self) {
  self
}

///|
pub extend BasicPermission with IsBasicPermission::{as_basic_permission}

///|
pub fn BasicPermission::as_serializable(
  self : BasicPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn BasicPermission::as_object(
  self : BasicPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGuard for BasicPermission with fn as_guard(self) {
  Guard::from_jobject(self.0)
}

///|
pub extend BasicPermission with IsGuard::{as_guard}

///|
pub impl IsPermission for BasicPermission with fn as_permission(self) {
  Permission::from_jobject(self.0)
}

///|
pub extend BasicPermission with IsPermission::{as_permission}

///|
let m_basic_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/BasicPermission", b"getActions", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#getActions()>
pub fn BasicPermission::actions(self : BasicPermission) -> String? {
  let value = m_basic_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_basic_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/BasicPermission", b"implies", b"(Ljava/security/Permission;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#implies(java.security.Permission)>
pub fn[T : IsPermission] BasicPermission::implies(
  self : BasicPermission,
  p : T,
) -> Bool {
  let value = m_basic_permission__implies.invoke_bool_obj(
    self.0,
    p.as_permission().as_jobject(),
  )
  value
}

///|
let m_basic_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/BasicPermission", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#BasicPermission(java.lang.String)>
pub fn BasicPermission::new(name : String) -> BasicPermission {
  let args = m_basic_permission__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_basic_permission__new.invoke_new(args)
  args.drop_locals()
  m_basic_permission__new.release_args()
  match made {
    Some(obj) => BasicPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BasicPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_basic_permission__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/BasicPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/BasicPermission#BasicPermission(java.lang.String,%20java.lang.String)>
pub fn BasicPermission::new_string(
  name : String,
  actions : String,
) -> BasicPermission {
  let args = m_basic_permission__new_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_basic_permission__new_string.invoke_new(args)
  args.drop_locals()
  m_basic_permission__new_string.release_args()
  match made {
    Some(obj) => BasicPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BasicPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BasicPermission::cast(
  obj : T,
) -> BasicPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#checkGuard(java.lang.Object)>
pub fn BasicPermission::check_guard(
  self : BasicPermission,
  object : @JniRuntime.JObject,
) -> Unit {
  self.as_permission().check_guard(object)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn BasicPermission::name(self : BasicPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn BasicPermission::new_permission_collection(
  self : BasicPermission,
) -> PermissionCollection? {
  self.as_permission().new_permission_collection()
}
