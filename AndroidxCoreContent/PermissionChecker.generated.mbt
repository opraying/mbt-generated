///|
/// This class provides permission check APIs that verify both the permission and the associated app op for this permission if such is defined.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker>
/// java: androidx.core.content.PermissionChecker
pub struct PermissionChecker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PermissionChecker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PermissionChecker with fn from_jobject(obj) {
  PermissionChecker(obj)
}

///|
pub impl @JniRuntime.JavaObject for PermissionChecker with fn static_class_name() {
  Some(b"androidx/core/content/PermissionChecker")
}

///|
pub impl Eq for PermissionChecker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PermissionChecker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PermissionChecker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PermissionChecker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PermissionChecker with Eq::{equal, not_equal}

///|
pub extend PermissionChecker with Hash::{hash_combine, hash}

///|
pub extend PermissionChecker with Show::{output, to_string}

///|
pub impl @debug.Debug for PermissionChecker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PermissionChecker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PermissionChecker with @debug.Debug::{to_repr}

///|
pub(open) trait IsPermissionChecker {
  fn as_permission_checker(Self) -> PermissionChecker
}

///|
pub impl IsPermissionChecker for PermissionChecker with fn as_permission_checker(
  self,
) {
  self
}

///|
pub extend PermissionChecker with IsPermissionChecker::{as_permission_checker}

///|
pub impl @JavaLang.IsObject for PermissionChecker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PermissionChecker with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#PERMISSION_DENIED>
pub const PermissionChecker_PERMISSION_DENIED : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#PERMISSION_DENIED_APP_OP>
pub const PermissionChecker_PERMISSION_DENIED_APP_OP : Int32 = -2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#PERMISSION_GRANTED>
pub const PermissionChecker_PERMISSION_GRANTED : Int32 = 0

///|
let m_permission_checker__check_calling_or_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PermissionChecker", b"checkCallingOrSelfPermission", b"(Landroid/content/Context;Ljava/lang/String;)I",
  true,
)

///|
/// Checks whether the IPC you are handling or your app has a given permission and whether the app op that corresponds to this permission is allowed.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#checkCallingOrSelfPermission(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] PermissionChecker::check_calling_or_self_permission(
  context : T,
  permission : String,
) -> Int32 {
  let args = m_permission_checker__check_calling_or_self_permission.borrow_args(
    2,
  )
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  let value = m_permission_checker__check_calling_or_self_permission.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_permission_checker__check_calling_or_self_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_permission_checker__check_calling_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PermissionChecker", b"checkCallingPermission", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I",
  true,
)

///|
/// Checks whether the IPC you are handling has a given permission and whether the app op that corresponds to this permission is allowed.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#checkCallingPermission(android.content.Context,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] PermissionChecker::check_calling_permission(
  context : T,
  permission : String,
  package_name : String?,
) -> Int32 {
  let args = m_permission_checker__check_calling_permission.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  args.set_string_opt(2, package_name)
  let value = m_permission_checker__check_calling_permission.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_permission_checker__check_calling_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_permission_checker__check_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PermissionChecker", b"checkPermission", b"(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;)I",
  true,
)

///|
/// Checks whether a given package in a UID and PID has a given permission and whether the app op that corresponds to this permission is allowed.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#checkPermission(android.content.Context,%20java.lang.String,%20int,%20int,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] PermissionChecker::check_permission(
  context : T,
  permission : String,
  pid : Int32,
  uid : Int32,
  package_name : String?,
) -> Int32 {
  let args = m_permission_checker__check_permission.borrow_args(5)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  args.set_i32(2, pid)
  args.set_i32(3, uid)
  args.set_string_opt(4, package_name)
  let value = m_permission_checker__check_permission.invoke_static_i32(args)
  args.drop_locals()
  m_permission_checker__check_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_permission_checker__check_self_permission : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/content/PermissionChecker", b"checkSelfPermission", b"(Landroid/content/Context;Ljava/lang/String;)I",
  true,
)

///|
/// Checks whether your app has a given permission and whether the app op that corresponds to this permission is allowed.
/// Docs: <https://developer.android.com/reference/androidx/core/content/PermissionChecker#checkSelfPermission(android.content.Context,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] PermissionChecker::check_self_permission(
  context : T,
  permission : String,
) -> Int32 {
  let args = m_permission_checker__check_self_permission.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, permission)
  let value = m_permission_checker__check_self_permission.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_permission_checker__check_self_permission.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PermissionChecker::cast(
  obj : T,
) -> PermissionChecker? {
  @JniRuntime.cast(obj.as_jobject())
}
