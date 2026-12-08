///|
/// Represents screenOrientationLock type value of a Trusted Web Activity: https://www.w3.org/TR/screen-orientation/#screenorientation-interface
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation>
/// java: androidx.browser.trusted.ScreenOrientation
pub struct ScreenOrientation(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation with fn from_jobject(obj) {
  ScreenOrientation(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScreenOrientation with fn static_class_name() {
  Some(b"androidx/browser/trusted/ScreenOrientation")
}

///|
pub impl Eq for ScreenOrientation with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScreenOrientation with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScreenOrientation with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScreenOrientation with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScreenOrientation with Eq::{equal, not_equal}

///|
pub extend ScreenOrientation with Hash::{hash_combine, hash}

///|
pub extend ScreenOrientation with Show::{output, to_string}

///|
pub impl @debug.Debug for ScreenOrientation with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScreenOrientation",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScreenOrientation with @debug.Debug::{to_repr}

///|
pub(open) trait IsScreenOrientation {
  fn as_screen_orientation(Self) -> ScreenOrientation
}

///|
pub impl IsScreenOrientation for ScreenOrientation with fn as_screen_orientation(
  self,
) {
  self
}

///|
pub extend ScreenOrientation with IsScreenOrientation::{as_screen_orientation}

///|
pub impl @JavaLang.IsObject for ScreenOrientation with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ScreenOrientation with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#ANY>
pub const ScreenOrientation_ANY : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#DEFAULT>
pub const ScreenOrientation_DEFAULT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#LANDSCAPE>
pub const ScreenOrientation_LANDSCAPE : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#LANDSCAPE_PRIMARY>
pub const ScreenOrientation_LANDSCAPE_PRIMARY : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#LANDSCAPE_SECONDARY>
pub const ScreenOrientation_LANDSCAPE_SECONDARY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#NATURAL>
pub const ScreenOrientation_NATURAL : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#PORTRAIT>
pub const ScreenOrientation_PORTRAIT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#PORTRAIT_PRIMARY>
pub const ScreenOrientation_PORTRAIT_PRIMARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/browser/trusted/ScreenOrientation#PORTRAIT_SECONDARY>
pub const ScreenOrientation_PORTRAIT_SECONDARY : Int32 = 2

///|
pub fn[T : @JniRuntime.JavaObject] ScreenOrientation::cast(
  obj : T,
) -> ScreenOrientation? {
  @JniRuntime.cast(obj.as_jobject())
}
