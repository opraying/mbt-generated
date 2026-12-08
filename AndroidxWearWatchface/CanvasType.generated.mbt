///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasType>
/// java: androidx.wear.watchface.CanvasType
pub struct CanvasType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CanvasType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CanvasType with fn from_jobject(obj) {
  CanvasType(obj)
}

///|
pub impl @JniRuntime.JavaObject for CanvasType with fn static_class_name() {
  Some(b"androidx/wear/watchface/CanvasType")
}

///|
pub impl Eq for CanvasType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CanvasType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CanvasType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CanvasType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CanvasType with Eq::{equal, not_equal}

///|
pub extend CanvasType with Hash::{hash_combine, hash}

///|
pub extend CanvasType with Show::{output, to_string}

///|
pub impl @debug.Debug for CanvasType with fn to_repr(self) {
  @debug.Repr::opaque_("CanvasType", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CanvasType with @debug.Debug::{to_repr}

///|
pub(open) trait IsCanvasType {
  fn as_canvas_type(Self) -> CanvasType
}

///|
pub impl IsCanvasType for CanvasType with fn as_canvas_type(self) {
  self
}

///|
pub extend CanvasType with IsCanvasType::{as_canvas_type}

///|
pub impl @JavaLang.IsObject for CanvasType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CanvasType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasType#HARDWARE>
pub const CanvasType_HARDWARE : Int32 = 1

///|
let f_canvas_type__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/CanvasType", b"INSTANCE", b"Landroidx/wear/watchface/CanvasType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasType#INSTANCE>
pub fn CanvasType::get_instance() -> CanvasType {
  match f_canvas_type__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      CanvasType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => CanvasType::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/CanvasType#SOFTWARE>
pub const CanvasType_SOFTWARE : Int32 = 0

///|
pub fn[T : @JniRuntime.JavaObject] CanvasType::cast(obj : T) -> CanvasType? {
  @JniRuntime.cast(obj.as_jobject())
}
