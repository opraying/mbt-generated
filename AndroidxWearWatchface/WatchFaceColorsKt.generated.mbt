///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColorsKt>
/// java: androidx.wear.watchface.WatchFaceColorsKt
pub struct WatchFaceColorsKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsKt with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsKt with fn from_jobject(obj) {
  WatchFaceColorsKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsKt with fn static_class_name() {
  Some(b"androidx/wear/watchface/WatchFaceColorsKt")
}

///|
pub impl Eq for WatchFaceColorsKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceColorsKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceColorsKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceColorsKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceColorsKt with Eq::{equal, not_equal}

///|
pub extend WatchFaceColorsKt with Hash::{hash_combine, hash}

///|
pub extend WatchFaceColorsKt with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceColorsKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceColorsKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceColorsKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceColorsKt {
  fn as_watch_face_colors_kt(Self) -> WatchFaceColorsKt
}

///|
pub impl IsWatchFaceColorsKt for WatchFaceColorsKt with fn as_watch_face_colors_kt(
  self,
) {
  self
}

///|
pub extend WatchFaceColorsKt with IsWatchFaceColorsKt::{as_watch_face_colors_kt}

///|
pub impl @JavaLang.IsObject for WatchFaceColorsKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WatchFaceColorsKt with @JavaLang.IsObject::{as_object}

///|
let m_watch_face_colors_kt__to_api_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/WatchFaceColorsKt", b"toApiFormat", b"(Landroidx/wear/watchface/data/WatchFaceColorsWireFormat;)Landroidx/wear/watchface/WatchFaceColors;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/WatchFaceColorsKt#toApiFormat(androidx.wear.watchface.data.WatchFaceColorsWireFormat)>
pub fn[T : @AndroidxWearWatchfaceData.IsWatchFaceColorsWireFormat] WatchFaceColorsKt::to_api_format(
  receiver : T,
) -> WatchFaceColors {
  let value = m_watch_face_colors_kt__to_api_format.invoke_static_obj_obj(
    receiver.as_watch_face_colors_wire_format().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      WatchFaceColors::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WatchFaceColors::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WatchFaceColorsKt::cast(
  obj : T,
) -> WatchFaceColorsKt? {
  @JniRuntime.cast(obj.as_jobject())
}
