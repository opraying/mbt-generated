///|
/// Class that defines different sides for insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side>
/// java: android.view.WindowInsets$Side
pub struct WindowInsets_Side(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Side with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Side with fn from_jobject(obj) {
  WindowInsets_Side(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Side with fn static_class_name() {
  Some(b"android/view/WindowInsets$Side")
}

///|
pub impl Eq for WindowInsets_Side with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsets_Side with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsets_Side with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsets_Side with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsets_Side with Eq::{equal, not_equal}

///|
pub extend WindowInsets_Side with Hash::{hash_combine, hash}

///|
pub extend WindowInsets_Side with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsets_Side with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsets_Side",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsets_Side with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsets_Side {
  fn as_window_insets_side(Self) -> WindowInsets_Side
}

///|
pub impl IsWindowInsets_Side for WindowInsets_Side with fn as_window_insets_side(
  self,
) {
  self
}

///|
pub extend WindowInsets_Side with IsWindowInsets_Side::{as_window_insets_side}

///|
pub impl @JavaLang.IsObject for WindowInsets_Side with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsets_Side with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side#BOTTOM>
pub const WindowInsets_Side_BOTTOM : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side#LEFT>
pub const WindowInsets_Side_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side#RIGHT>
pub const WindowInsets_Side_RIGHT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side#TOP>
pub const WindowInsets_Side_TOP : Int32 = 2

///|
let m_window_insets_side__all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Side", b"all", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Side#all()>
pub fn WindowInsets_Side::all() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_side__all.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Side::all_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsets_Side::cast(
  obj : T,
) -> WindowInsets_Side? {
  @JniRuntime.cast(obj.as_jobject())
}
