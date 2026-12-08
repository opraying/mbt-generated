///|
/// Class that defines different types of sources causing window insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type>
/// java: androidx.core.view.WindowInsetsCompat$Type
pub struct WindowInsetsCompat_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type with fn from_jobject(
  obj,
) {
  WindowInsetsCompat_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsetsCompat_Type with fn static_class_name() {
  Some(b"androidx/core/view/WindowInsetsCompat$Type")
}

///|
pub impl Eq for WindowInsetsCompat_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsetsCompat_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsetsCompat_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsetsCompat_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsetsCompat_Type with Eq::{equal, not_equal}

///|
pub extend WindowInsetsCompat_Type with Hash::{hash_combine, hash}

///|
pub extend WindowInsetsCompat_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsetsCompat_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsetsCompat_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsetsCompat_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsetsCompat_Type {
  fn as_window_insets_compat_type(Self) -> WindowInsetsCompat_Type
}

///|
pub impl IsWindowInsetsCompat_Type for WindowInsetsCompat_Type with fn as_window_insets_compat_type(
  self,
) {
  self
}

///|
pub extend WindowInsetsCompat_Type with IsWindowInsetsCompat_Type::{
  as_window_insets_compat_type,
}

///|
pub impl @JavaLang.IsObject for WindowInsetsCompat_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsetsCompat_Type with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_compat_type__caption_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"captionBar", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#captionBar()>
pub fn WindowInsetsCompat_Type::caption_bar() -> Int32 {
  let value = m_window_insets_compat_type__caption_bar.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"displayCutout", b"()I", true,
)

///|
/// Returns an insets type representing the area that used by `DisplayCutoutCompat`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#displayCutout()>
pub fn WindowInsetsCompat_Type::display_cutout() -> Int32 {
  let value = m_window_insets_compat_type__display_cutout.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"ime", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#ime()>
pub fn WindowInsetsCompat_Type::ime() -> Int32 {
  let value = m_window_insets_compat_type__ime.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__mandatory_system_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"mandatorySystemGestures", b"()I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#mandatorySystemGestures()>
pub fn WindowInsetsCompat_Type::mandatory_system_gestures() -> Int32 {
  let value = m_window_insets_compat_type__mandatory_system_gestures.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__navigation_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"navigationBars", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#navigationBars()>
pub fn WindowInsetsCompat_Type::navigation_bars() -> Int32 {
  let value = m_window_insets_compat_type__navigation_bars.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__status_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"statusBars", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#statusBars()>
pub fn WindowInsetsCompat_Type::status_bars() -> Int32 {
  let value = m_window_insets_compat_type__status_bars.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__system_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"systemBars", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#systemBars()>
pub fn WindowInsetsCompat_Type::system_bars() -> Int32 {
  let value = m_window_insets_compat_type__system_bars.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__system_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"systemGestures", b"()I", true,
)

///|
/// Returns an insets type representing the system gesture insets.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#systemGestures()>
pub fn WindowInsetsCompat_Type::system_gestures() -> Int32 {
  let value = m_window_insets_compat_type__system_gestures.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__system_overlays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"systemOverlays", b"()I", true,
)

///|
/// System overlays represent the insets caused by the system visible elements.
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#systemOverlays()>
pub fn WindowInsetsCompat_Type::system_overlays() -> Int32 {
  let value = m_window_insets_compat_type__system_overlays.invoke_static_i32_0()
  value
}

///|
let m_window_insets_compat_type__tappable_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/WindowInsetsCompat$Type", b"tappableElement", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/WindowInsetsCompat.Type#tappableElement()>
pub fn WindowInsetsCompat_Type::tappable_element() -> Int32 {
  let value = m_window_insets_compat_type__tappable_element.invoke_static_i32_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsetsCompat_Type::cast(
  obj : T,
) -> WindowInsetsCompat_Type? {
  @JniRuntime.cast(obj.as_jobject())
}
