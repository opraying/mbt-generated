///|
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncherKt>
/// java: androidx.activity.result.ActivityResultLauncherKt
pub struct ActivityResultLauncherKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityResultLauncherKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultLauncherKt with fn from_jobject(
  obj,
) {
  ActivityResultLauncherKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityResultLauncherKt with fn static_class_name() {
  Some(b"androidx/activity/result/ActivityResultLauncherKt")
}

///|
pub impl Eq for ActivityResultLauncherKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityResultLauncherKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityResultLauncherKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultLauncherKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultLauncherKt with Eq::{equal, not_equal}

///|
pub extend ActivityResultLauncherKt with Hash::{hash_combine, hash}

///|
pub extend ActivityResultLauncherKt with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityResultLauncherKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityResultLauncherKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultLauncherKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultLauncherKt {
  fn as_activity_result_launcher_kt(Self) -> ActivityResultLauncherKt
}

///|
pub impl IsActivityResultLauncherKt for ActivityResultLauncherKt with fn as_activity_result_launcher_kt(
  self,
) {
  self
}

///|
pub extend ActivityResultLauncherKt with IsActivityResultLauncherKt::{
  as_activity_result_launcher_kt,
}

///|
pub impl @JavaLang.IsObject for ActivityResultLauncherKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultLauncherKt with @JavaLang.IsObject::{as_object}

///|
let m_activity_result_launcher_kt__launch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncherKt", b"launch", b"(Landroidx/activity/result/ActivityResultLauncher;Landroidx/core/app/ActivityOptionsCompat;)V",
  true,
)

///|
/// signature: (Landroidx/activity/result/ActivityResultLauncher<Ljava/lang/Void;>;Landroidx/core/app/ActivityOptionsCompat;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncherKt#launch(androidx.activity.result.ActivityResultLauncher,%20androidx.core.app.ActivityOptionsCompat)>
pub fn[
  T0 : IsActivityResultLauncher,
  T1 : @AndroidxCoreApp.IsActivityOptionsCompat,
] ActivityResultLauncherKt::launch(
  receiver : T0,
  options : T1?,
) -> Unit {
  let args = m_activity_result_launcher_kt__launch.borrow_args(2)
  let held0 = receiver.as_activity_result_launcher().as_jobject()
  args.set_obj(0, held0)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_options_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_activity_result_launcher_kt__launch.invoke_static_void(args)
  m_activity_result_launcher_kt__launch.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_activity_result_launcher_kt__launch_unit : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/ActivityResultLauncherKt", b"launchUnit", b"(Landroidx/activity/result/ActivityResultLauncher;Landroidx/core/app/ActivityOptionsCompat;)V",
  true,
)

///|
/// signature: (Landroidx/activity/result/ActivityResultLauncher<Lkotlin/Unit;>;Landroidx/core/app/ActivityOptionsCompat;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/ActivityResultLauncherKt#launchUnit(androidx.activity.result.ActivityResultLauncher,%20androidx.core.app.ActivityOptionsCompat)>
pub fn[
  T0 : IsActivityResultLauncher,
  T1 : @AndroidxCoreApp.IsActivityOptionsCompat,
] ActivityResultLauncherKt::launch_unit(
  receiver : T0,
  options : T1?,
) -> Unit {
  let args = m_activity_result_launcher_kt__launch_unit.borrow_args(2)
  let held0 = receiver.as_activity_result_launcher().as_jobject()
  args.set_obj(0, held0)
  let held1 = match options {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_activity_options_compat().as_jobject()
  }
  args.set_obj(1, held1)
  m_activity_result_launcher_kt__launch_unit.invoke_static_void(args)
  m_activity_result_launcher_kt__launch_unit.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityResultLauncherKt::cast(
  obj : T,
) -> ActivityResultLauncherKt? {
  @JniRuntime.cast(obj.as_jobject())
}
