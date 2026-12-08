///|
/// Docs: <https://developer.android.com/reference/java/security/AllPermission>
/// java: java.security.AllPermission
pub struct AllPermission(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AllPermission with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AllPermission with fn from_jobject(obj) {
  AllPermission(obj)
}

///|
pub impl @JniRuntime.JavaObject for AllPermission with fn static_class_name() {
  Some(b"java/security/AllPermission")
}

///|
pub impl Eq for AllPermission with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AllPermission with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AllPermission with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AllPermission with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AllPermission with Eq::{equal, not_equal}

///|
pub extend AllPermission with Hash::{hash_combine, hash}

///|
pub extend AllPermission with Show::{output, to_string}

///|
pub impl @debug.Debug for AllPermission with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AllPermission",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AllPermission with @debug.Debug::{to_repr}

///|
pub(open) trait IsAllPermission {
  fn as_all_permission(Self) -> AllPermission
}

///|
pub impl IsAllPermission for AllPermission with fn as_all_permission(self) {
  self
}

///|
pub extend AllPermission with IsAllPermission::{as_all_permission}

///|
pub fn AllPermission::as_serializable(
  self : AllPermission,
) -> @JniRuntime.JObject {
  self.0
}

///|
pub fn AllPermission::as_object(self : AllPermission) -> @JniRuntime.JObject {
  self.0
}

///|
pub impl IsGuard for AllPermission with fn as_guard(self) {
  Guard::from_jobject(self.0)
}

///|
pub extend AllPermission with IsGuard::{as_guard}

///|
pub impl IsPermission for AllPermission with fn as_permission(self) {
  Permission::from_jobject(self.0)
}

///|
pub extend AllPermission with IsPermission::{as_permission}

///|
let m_all_permission__actions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AllPermission", b"getActions", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AllPermission#getActions()>
pub fn AllPermission::actions(self : AllPermission) -> String? {
  let value = m_all_permission__actions.invoke_string_0(self.0)
  value
}

///|
let m_all_permission__implies : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AllPermission", b"implies", b"(Ljava/security/Permission;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AllPermission#implies(java.security.Permission)>
pub fn[T : IsPermission] AllPermission::implies(
  self : AllPermission,
  p : T,
) -> Bool {
  let value = m_all_permission__implies.invoke_bool_obj(
    self.0,
    p.as_permission().as_jobject(),
  )
  value
}

///|
let m_all_permission__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AllPermission", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AllPermission#AllPermission()>
pub fn AllPermission::new() -> AllPermission {
  let made = m_all_permission__new.invoke_new_0()
  match made {
    Some(obj) => AllPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AllPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_all_permission__new_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/security/AllPermission", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/security/AllPermission#AllPermission(java.lang.String,%20java.lang.String)>
pub fn AllPermission::new_string_string(
  name : String,
  actions : String,
) -> AllPermission {
  let args = m_all_permission__new_string_string.borrow_args(2)
  args.set_string(0, name)
  args.set_string(1, actions)
  let made = m_all_permission__new_string_string.invoke_new(args)
  args.drop_locals()
  m_all_permission__new_string_string.release_args()
  match made {
    Some(obj) => AllPermission::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AllPermission::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] AllPermission::cast(
  obj : T,
) -> AllPermission? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#checkGuard(java.lang.Object)>
pub fn AllPermission::check_guard(
  self : AllPermission,
  object : @JniRuntime.JObject,
) -> Unit {
  self.as_permission().check_guard(object)
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#getName()>
pub fn AllPermission::name(self : AllPermission) -> String? {
  self.as_permission().name()
}

///|
/// Docs: <https://developer.android.com/reference/java/security/Permission#newPermissionCollection()>
pub fn AllPermission::new_permission_collection(
  self : AllPermission,
) -> PermissionCollection? {
  self.as_permission().new_permission_collection()
}
