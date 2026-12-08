///|
/// Customizable delegate that allows delegating permission compatibility methods to a custom implementation.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.PermissionCompatDelegate>
/// java: androidx.core.app.ActivityCompat$PermissionCompatDelegate
pub struct ActivityCompat_PermissionCompatDelegate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_PermissionCompatDelegate with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_PermissionCompatDelegate with fn from_jobject(
  obj,
) {
  ActivityCompat_PermissionCompatDelegate(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityCompat_PermissionCompatDelegate with fn static_class_name() {
  Some(b"androidx/core/app/ActivityCompat$PermissionCompatDelegate")
}

///|
pub impl Eq for ActivityCompat_PermissionCompatDelegate with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityCompat_PermissionCompatDelegate with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityCompat_PermissionCompatDelegate with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with Eq::{equal, not_equal}

///|
pub extend ActivityCompat_PermissionCompatDelegate with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ActivityCompat_PermissionCompatDelegate with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityCompat_PermissionCompatDelegate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityCompat_PermissionCompatDelegate {
  fn as_activity_compat_permission_compat_delegate(Self) -> ActivityCompat_PermissionCompatDelegate
}

///|
pub impl IsActivityCompat_PermissionCompatDelegate for ActivityCompat_PermissionCompatDelegate with fn as_activity_compat_permission_compat_delegate(
  self,
) {
  self
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with IsActivityCompat_PermissionCompatDelegate::{
  as_activity_compat_permission_compat_delegate,
}

///|
pub impl @JavaLang.IsObject for ActivityCompat_PermissionCompatDelegate with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityCompat_PermissionCompatDelegate with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_compat_permission_compat_delegate__on_activity_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat$PermissionCompatDelegate", b"onActivityResult",
  b"(Landroid/app/Activity;IILandroid/content/Intent;)Z", false,
)

///|
/// Determines whether the delegate should handle the permission request as part of `FragmentActivity#onActivityResult(int, int, Intent)`.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.PermissionCompatDelegate#onActivityResult(android.app.Activity,%20int,%20int,%20android.content.Intent)>
pub fn[T0 : @AndroidApp.IsActivity, T3 : @AndroidContent.IsIntent] ActivityCompat_PermissionCompatDelegate::on_activity_result(
  self : ActivityCompat_PermissionCompatDelegate,
  activity : T0,
  request_code : Int32,
  result_code : Int32,
  data : T3?,
) -> Bool {
  let args = m_activity_compat_permission_compat_delegate__on_activity_result.borrow_args(
    4,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, request_code)
  args.set_i32(2, result_code)
  let held3 = match data {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_intent().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_activity_compat_permission_compat_delegate__on_activity_result.invoke_bool(
    self.0,
    args,
  )
  m_activity_compat_permission_compat_delegate__on_activity_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held3)
  value
}

///|
let m_activity_compat_permission_compat_delegate__request_permissions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityCompat$PermissionCompatDelegate", b"requestPermissions",
  b"(Landroid/app/Activity;[Ljava/lang/String;I)Z", false,
)

///|
/// Determines whether the delegate should handle `ActivityCompat#requestPermissions(Activity, String[], int)`, and request permissions if applicable.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityCompat.PermissionCompatDelegate#requestPermissions(android.app.Activity,%20java.lang.String[],%20int)>
pub fn[T : @AndroidApp.IsActivity] ActivityCompat_PermissionCompatDelegate::request_permissions(
  self : ActivityCompat_PermissionCompatDelegate,
  activity : T,
  permissions : @JniRuntime.JObjectArray[@JavaLang.JString],
  request_code : Int32,
) -> Bool {
  let args = m_activity_compat_permission_compat_delegate__request_permissions.borrow_args(
    3,
  )
  let held0 = activity.as_activity().as_jobject()
  args.set_obj(0, held0)
  let held1 = permissions.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, request_code)
  let value = m_activity_compat_permission_compat_delegate__request_permissions.invoke_bool(
    self.0,
    args,
  )
  m_activity_compat_permission_compat_delegate__request_permissions.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityCompat_PermissionCompatDelegate::cast(
  obj : T,
) -> ActivityCompat_PermissionCompatDelegate? {
  @JniRuntime.cast(obj.as_jobject())
}
