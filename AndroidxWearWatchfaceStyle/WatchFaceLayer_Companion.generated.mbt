///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/WatchFaceLayer.Companion>
/// java: androidx.wear.watchface.style.WatchFaceLayer$Companion
pub struct WatchFaceLayer_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer_Companion with fn from_jobject(
  obj,
) {
  WatchFaceLayer_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceLayer_Companion with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/WatchFaceLayer$Companion")
}

///|
pub impl Eq for WatchFaceLayer_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceLayer_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceLayer_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceLayer_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceLayer_Companion with Eq::{equal, not_equal}

///|
pub extend WatchFaceLayer_Companion with Hash::{hash_combine, hash}

///|
pub extend WatchFaceLayer_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceLayer_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceLayer_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceLayer_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceLayer_Companion {
  fn as_watch_face_layer_companion(Self) -> WatchFaceLayer_Companion
}

///|
pub impl IsWatchFaceLayer_Companion for WatchFaceLayer_Companion with fn as_watch_face_layer_companion(
  self,
) {
  self
}

///|
pub extend WatchFaceLayer_Companion with IsWatchFaceLayer_Companion::{
  as_watch_face_layer_companion,
}

///|
pub impl @JavaLang.IsObject for WatchFaceLayer_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceLayer_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceLayer_Companion::cast(
  obj : T,
) -> WatchFaceLayer_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
