///|
/// Helper for accessing features in `android.app.AppOpsManager`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat>
/// java: androidx.core.app.AppOpsManagerCompat
pub struct AppOpsManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppOpsManagerCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManagerCompat with fn from_jobject(
  obj,
) {
  AppOpsManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/AppOpsManagerCompat")
}

///|
pub impl Eq for AppOpsManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppOpsManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppOpsManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppOpsManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppOpsManagerCompat with Eq::{equal, not_equal}

///|
pub extend AppOpsManagerCompat with Hash::{hash_combine, hash}

///|
pub extend AppOpsManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for AppOpsManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppOpsManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppOpsManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppOpsManagerCompat {
  fn as_app_ops_manager_compat(Self) -> AppOpsManagerCompat
}

///|
pub impl IsAppOpsManagerCompat for AppOpsManagerCompat with fn as_app_ops_manager_compat(
  self,
) {
  self
}

///|
pub extend AppOpsManagerCompat with IsAppOpsManagerCompat::{
  as_app_ops_manager_compat,
}

///|
pub impl @JavaLang.IsObject for AppOpsManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppOpsManagerCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#MODE_ALLOWED>
pub const AppOpsManagerCompat_MODE_ALLOWED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#MODE_DEFAULT>
pub const AppOpsManagerCompat_MODE_DEFAULT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#MODE_ERRORED>
pub const AppOpsManagerCompat_MODE_ERRORED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#MODE_IGNORED>
pub const AppOpsManagerCompat_MODE_IGNORED : Int32 = 1

///|
let m_app_ops_manager_compat__check_or_note_proxy_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"checkOrNoteProxyOp", b"(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)I",
  true,
)

///|
/// Check op for both proxy and proxied packages.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#checkOrNoteProxyOp(android.content.Context,%20int,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppOpsManagerCompat::check_or_note_proxy_op(
  context : T,
  proxy_uid : Int32,
  op : String,
  proxied_package_name : String,
) -> Int32 {
  let args = m_app_ops_manager_compat__check_or_note_proxy_op.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, proxy_uid)
  args.set_string(2, op)
  args.set_string(3, proxied_package_name)
  let value = m_app_ops_manager_compat__check_or_note_proxy_op.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_app_ops_manager_compat__check_or_note_proxy_op.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_app_ops_manager_compat__note_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"noteOp", b"(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)I",
  true,
)

///|
/// Make note of an application performing an operation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#noteOp(android.content.Context,%20java.lang.String,%20int,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppOpsManagerCompat::note_op(
  context : T,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager_compat__note_op.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, op)
  args.set_i32(2, uid)
  args.set_string(3, package_name)
  let value = m_app_ops_manager_compat__note_op.invoke_static_i32(args)
  args.drop_locals()
  m_app_ops_manager_compat__note_op.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_app_ops_manager_compat__note_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"noteOpNoThrow", b"(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)I",
  true,
)

///|
/// Like `#noteOp` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#noteOpNoThrow(android.content.Context,%20java.lang.String,%20int,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppOpsManagerCompat::note_op_no_throw(
  context : T,
  op : String,
  uid : Int32,
  package_name : String,
) -> Int32 {
  let args = m_app_ops_manager_compat__note_op_no_throw.borrow_args(4)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, op)
  args.set_i32(2, uid)
  args.set_string(3, package_name)
  let value = m_app_ops_manager_compat__note_op_no_throw.invoke_static_i32(args)
  args.drop_locals()
  m_app_ops_manager_compat__note_op_no_throw.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_app_ops_manager_compat__note_proxy_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"noteProxyOp", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I",
  true,
)

///|
/// Make note of an application performing an operation on behalf of another application when handling an IPC.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#noteProxyOp(android.content.Context,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppOpsManagerCompat::note_proxy_op(
  context : T,
  op : String,
  proxied_package_name : String,
) -> Int32 {
  let args = m_app_ops_manager_compat__note_proxy_op.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, op)
  args.set_string(2, proxied_package_name)
  let value = m_app_ops_manager_compat__note_proxy_op.invoke_static_i32(args)
  args.drop_locals()
  m_app_ops_manager_compat__note_proxy_op.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_app_ops_manager_compat__note_proxy_op_no_throw : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"noteProxyOpNoThrow", b"(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I",
  true,
)

///|
/// Like `#noteProxyOp(Context, String, String)` but instead of throwing a `SecurityException` it returns `#MODE_ERRORED`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#noteProxyOpNoThrow(android.content.Context,%20java.lang.String,%20java.lang.String)>
pub fn[T : @AndroidContent.IsContext] AppOpsManagerCompat::note_proxy_op_no_throw(
  context : T,
  op : String,
  proxied_package_name : String,
) -> Int32 {
  let args = m_app_ops_manager_compat__note_proxy_op_no_throw.borrow_args(3)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, op)
  args.set_string(2, proxied_package_name)
  let value = m_app_ops_manager_compat__note_proxy_op_no_throw.invoke_static_i32(
    args,
  )
  args.drop_locals()
  m_app_ops_manager_compat__note_proxy_op_no_throw.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_app_ops_manager_compat__permission_to_op : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/AppOpsManagerCompat", b"permissionToOp", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Gets the app op name associated with a given permission.
/// Docs: <https://developer.android.com/reference/androidx/core/app/AppOpsManagerCompat#permissionToOp(java.lang.String)>
pub fn AppOpsManagerCompat::permission_to_op(permission : String) -> String? {
  let args = m_app_ops_manager_compat__permission_to_op.borrow_args(1)
  args.set_string(0, permission)
  let value = m_app_ops_manager_compat__permission_to_op.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_app_ops_manager_compat__permission_to_op.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AppOpsManagerCompat::cast(
  obj : T,
) -> AppOpsManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
