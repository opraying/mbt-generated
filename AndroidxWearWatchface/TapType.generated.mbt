///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapType>
/// java: androidx.wear.watchface.TapType
pub struct TapType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TapType with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TapType with fn from_jobject(obj) {
  TapType(obj)
}

///|
pub impl @JniRuntime.JavaObject for TapType with fn static_class_name() {
  Some(b"androidx/wear/watchface/TapType")
}

///|
pub impl Eq for TapType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TapType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TapType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TapType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TapType with Eq::{equal, not_equal}

///|
pub extend TapType with Hash::{hash_combine, hash}

///|
pub extend TapType with Show::{output, to_string}

///|
pub impl @debug.Debug for TapType with fn to_repr(self) {
  @debug.Repr::opaque_("TapType", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TapType with @debug.Debug::{to_repr}

///|
pub(open) trait IsTapType {
  fn as_tap_type(Self) -> TapType
}

///|
pub impl IsTapType for TapType with fn as_tap_type(self) {
  self
}

///|
pub extend TapType with IsTapType::{as_tap_type}

///|
pub impl @JavaLang.IsObject for TapType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TapType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapType#CANCEL>
pub const TapType_CANCEL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapType#DOWN>
pub const TapType_DOWN : Int32 = 0

///|
let f_tap_type__instance : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/TapType", b"INSTANCE", b"Landroidx/wear/watchface/TapType;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapType#INSTANCE>
pub fn TapType::get_instance() -> TapType {
  match f_tap_type__instance.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      TapType::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => TapType::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/TapType#UP>
pub const TapType_UP : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] TapType::cast(obj : T) -> TapType? {
  @JniRuntime.cast(obj.as_jobject())
}
