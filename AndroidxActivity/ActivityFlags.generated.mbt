///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ActivityFlags>
/// java: androidx.activity.ActivityFlags
pub struct ActivityFlags(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityFlags with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityFlags with fn from_jobject(obj) {
  ActivityFlags(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityFlags with fn static_class_name() {
  Some(b"androidx/activity/ActivityFlags")
}

///|
pub impl Eq for ActivityFlags with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityFlags with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityFlags with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityFlags with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityFlags with Eq::{equal, not_equal}

///|
pub extend ActivityFlags with Hash::{hash_combine, hash}

///|
pub extend ActivityFlags with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityFlags with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityFlags",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityFlags with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityFlags {
  fn as_activity_flags(Self) -> ActivityFlags
}

///|
pub impl IsActivityFlags for ActivityFlags with fn as_activity_flags(self) {
  self
}

///|
pub extend ActivityFlags with IsActivityFlags::{as_activity_flags}

///|
pub impl @JavaLang.IsObject for ActivityFlags with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityFlags with @JavaLang.IsObject::{as_object}

///|
let f_activity_flags__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/ActivityFlags", b"INSTANCE", b"Landroidx/activity/ActivityFlags;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ActivityFlags#INSTANCE>
pub fn ActivityFlags::get_instance() -> ActivityFlags {
  match f_activity_flags__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ActivityFlags::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ActivityFlags::from_jobject(obj)
  }
}

///|
let f_activity_flags__is_on_back_pressed_lifecycle_order_maintained : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/ActivityFlags", b"isOnBackPressedLifecycleOrderMaintained",
  b"Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/ActivityFlags#isOnBackPressedLifecycleOrderMaintained>
pub fn ActivityFlags::get_is_on_back_pressed_lifecycle_order_maintained() -> Bool {
  f_activity_flags__is_on_back_pressed_lifecycle_order_maintained.get_static_bool()
}

///|
pub fn ActivityFlags::set_is_on_back_pressed_lifecycle_order_maintained(
  value : Bool,
) -> Unit {
  f_activity_flags__is_on_back_pressed_lifecycle_order_maintained.set_static_bool(
    value,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityFlags::cast(
  obj : T,
) -> ActivityFlags? {
  @JniRuntime.cast(obj.as_jobject())
}
