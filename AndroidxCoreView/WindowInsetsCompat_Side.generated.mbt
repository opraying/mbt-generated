///|
/// Class that defines different sides for insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side>
/// java: androidx.core.view.WindowInsetsCompat$Side
pub struct WindowInsetsCompat_Side(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side with fn from_jobject(
  obj,
) {
  WindowInsetsCompat_Side(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Side with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat$Side")
}

///|
pub impl Eq for WindowInsetsCompat_Side with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsCompat_Side with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsCompat_Side with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsCompat_Side with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsCompat_Side with Eq::{equal, not_equal}

///|
pub extend WindowInsetsCompat_Side with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsCompat_Side with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsCompat_Side with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsCompat_Side",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsCompat_Side with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsCompat_Side {
  fn as_window_insets_compat_side(Self) -> WindowInsetsCompat_Side
}

///|
pub impl IsWindowInsetsCompat_Side for WindowInsetsCompat_Side with fn as_window_insets_compat_side(
  self,
) {
  self
}

///|
pub extend WindowInsetsCompat_Side with IsWindowInsetsCompat_Side::{
  as_window_insets_compat_side,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsCompat_Side with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Side with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side#BOTTOM>
pub const WindowInsetsCompat_Side_BOTTOM : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side#LEFT>
pub const WindowInsetsCompat_Side_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side#RIGHT>
pub const WindowInsetsCompat_Side_RIGHT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side#TOP>
pub const WindowInsetsCompat_Side_TOP : Int32 = 2

///|
let m_window_insets_compat_side__all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Side", b"all", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Side#all()>
pub fn WindowInsetsCompat_Side::all() -> Int32 {
  let value = m_window_insets_compat_side__all.invoke_static_i32_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat_Side::cast(
  obj : T,
) -> WindowInsetsCompat_Side? {
  @JniRuntime.cast(obj.as_jobject())
}
