/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety>
/// java: androidx.wear.watchface.complications.datasource.TargetWatchFaceSafety
pub struct TargetWatchFaceSafety(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for TargetWatchFaceSafety with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for TargetWatchFaceSafety with from_jobject(obj) {
  TargetWatchFaceSafety(obj)
}

pub impl @JniRuntime.JavaObject for TargetWatchFaceSafety with static_class_name() {
  Some(b"androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety")
}

pub impl Eq for TargetWatchFaceSafety with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for TargetWatchFaceSafety with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for TargetWatchFaceSafety with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend TargetWatchFaceSafety with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend TargetWatchFaceSafety with Eq::{equal, not_equal}

pub extend TargetWatchFaceSafety with Hash::{hash_combine, hash}

pub extend TargetWatchFaceSafety with Show::{output, to_string}

pub impl @debug.Debug for TargetWatchFaceSafety with to_repr(self) {
  @debug.Repr::opaque_("TargetWatchFaceSafety", @debug.Repr::literal(self.0.to_string()))
}

pub extend TargetWatchFaceSafety with @debug.Debug::{to_repr}

pub(open) trait IsTargetWatchFaceSafety {
  as_target_watch_face_safety(Self) -> TargetWatchFaceSafety
}

pub impl IsTargetWatchFaceSafety for TargetWatchFaceSafety with as_target_watch_face_safety(self) {
  self
}

pub extend TargetWatchFaceSafety with IsTargetWatchFaceSafety::{as_target_watch_face_safety}

pub impl @JavaLang.IsObject for TargetWatchFaceSafety with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend TargetWatchFaceSafety with @JavaLang.IsObject::{as_object}

let f_target_watch_face_safety__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(b"androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety", b"INSTANCE", b"Landroidx/wear/watchface/complications/datasource/TargetWatchFaceSafety;", true)
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety#INSTANCE>
pub fn TargetWatchFaceSafety::get_instance() -> TargetWatchFaceSafety {
  match f_target_watch_face_safety__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TargetWatchFaceSafety::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TargetWatchFaceSafety::from_jobject(obj)
  }
}

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety#SAFE>
pub const TargetWatchFaceSafety_SAFE : Int = 1

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety#UNKNOWN>
pub const TargetWatchFaceSafety_UNKNOWN : Int = 0

/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/datasource/TargetWatchFaceSafety#UNSAFE>
pub const TargetWatchFaceSafety_UNSAFE : Int = 2

pub fn[T : @JniRuntime.JavaObject] TargetWatchFaceSafety::cast(obj : T) -> TargetWatchFaceSafety? {
  @JniRuntime.cast(obj.as_jobject())
}

