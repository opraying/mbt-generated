///|
/// Helper for accessing features in `android.app.ActivityManager` in a backwards compatible fashion.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityManagerCompat>
/// java: androidx.core.app.ActivityManagerCompat
pub struct ActivityManagerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityManagerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityManagerCompat with fn from_jobject(
  obj,
) {
  ActivityManagerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityManagerCompat with fn static_class_name() {
  Some(b"androidx/core/app/ActivityManagerCompat")
}

///|
pub impl Eq for ActivityManagerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityManagerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityManagerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityManagerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityManagerCompat with Eq::{equal, not_equal}

///|
pub extend ActivityManagerCompat with Hash::{hash_combine, hash}

///|
pub extend ActivityManagerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityManagerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityManagerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityManagerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityManagerCompat {
  fn as_activity_manager_compat(Self) -> ActivityManagerCompat
}

///|
pub impl IsActivityManagerCompat for ActivityManagerCompat with fn as_activity_manager_compat(
  self,
) {
  self
}

///|
pub extend ActivityManagerCompat with IsActivityManagerCompat::{
  as_activity_manager_compat,
}

///|
pub impl @JavaLang.IsObject for ActivityManagerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityManagerCompat with @JavaLang.IsObject::{as_object}

///|
let m_activity_manager_compat__is_low_ram_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/app/ActivityManagerCompat", b"isLowRamDevice", b"(Landroid/app/ActivityManager;)Z",
  true,
)

///|
/// Returns true if this is a low-RAM device.
/// Docs: <https://developer.android.com/reference/androidx/core/app/ActivityManagerCompat#isLowRamDevice(android.app.ActivityManager)>
pub fn[T : @AndroidApp.IsActivityManager] ActivityManagerCompat::is_low_ram_device(
  activity_manager : T,
) -> Bool {
  let value = m_activity_manager_compat__is_low_ram_device.invoke_static_bool_obj(
    activity_manager.as_activity_manager().as_jobject(),
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityManagerCompat::cast(
  obj : T,
) -> ActivityManagerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
