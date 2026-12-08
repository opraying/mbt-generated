///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceType>
/// java: androidx.wear.watchface.WatchFaceType
pub struct WatchFaceType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceType with fn from_jobject(obj) {
  WatchFaceType(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceType with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceType")
}

///|
pub impl Eq for WatchFaceType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceType with Eq::{equal, not_equal}

///|
pub extend WatchFaceType with Hash::{hash_combine, hash}

///|
pub extend WatchFaceType with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceType with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceType {
  fn as_watch_face_type(Self) -> WatchFaceType
}

///|
pub impl IsWatchFaceType for WatchFaceType with fn as_watch_face_type(self) {
  self
}

///|
pub extend WatchFaceType with IsWatchFaceType::{as_watch_face_type}

///|
pub impl @JavaLang.IsObject for WatchFaceType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceType#ANALOG>
pub const WatchFaceType_ANALOG : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceType#DIGITAL>
pub const WatchFaceType_DIGITAL : Int32 = 1

///|
let f_watch_face_type__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/WatchFaceType", b"INSTANCE", b"Landroidx/wear/watchface/WatchFaceType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceType#INSTANCE>
pub fn WatchFaceType::get_instance() -> WatchFaceType {
  match f_watch_face_type__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WatchFaceType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceType::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceType::cast(
  obj : T,
) -> WatchFaceType? {
  @JniRuntime.cast(obj.as_jobject())
}
