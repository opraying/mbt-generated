///|
/// Class that defines different types of sources causing window insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type>
/// java: android.view.WindowInsets$Type
pub struct WindowInsets_Type(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Type with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Type with fn from_jobject(obj) {
  WindowInsets_Type(obj)
}

///|
pub impl @JniRuntime.JavaObject for WindowInsets_Type with fn static_class_name() {
  Some(b"android/view/WindowInsets$Type")
}

///|
pub impl Eq for WindowInsets_Type with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WindowInsets_Type with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WindowInsets_Type with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WindowInsets_Type with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WindowInsets_Type with Eq::{equal, not_equal}

///|
pub extend WindowInsets_Type with Hash::{hash_combine, hash}

///|
pub extend WindowInsets_Type with Show::{output, to_string}

///|
pub impl @debug.Debug for WindowInsets_Type with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WindowInsets_Type",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WindowInsets_Type with @debug.Debug::{to_repr}

///|
pub(open) trait IsWindowInsets_Type {
  fn as_window_insets_type(Self) -> WindowInsets_Type
}

///|
pub impl IsWindowInsets_Type for WindowInsets_Type with fn as_window_insets_type(
  self,
) {
  self
}

///|
pub extend WindowInsets_Type with IsWindowInsets_Type::{as_window_insets_type}

///|
pub impl @JavaLang.IsObject for WindowInsets_Type with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WindowInsets_Type with @JavaLang.IsObject::{as_object}

///|
let m_window_insets_type__caption_bar : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"captionBar", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#captionBar()>
pub fn WindowInsets_Type::caption_bar() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__caption_bar.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::caption_bar_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__display_cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"displayCutout", b"()I", true,
)

///|
/// Returns an insets type representing the area that used by `DisplayCutout`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#displayCutout()>
pub fn WindowInsets_Type::display_cutout() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__display_cutout.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::display_cutout_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__ime : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"ime", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#ime()>
pub fn WindowInsets_Type::ime() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__ime.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::ime_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__mandatory_system_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"mandatorySystemGestures", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#mandatorySystemGestures()>
pub fn WindowInsets_Type::mandatory_system_gestures() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__mandatory_system_gestures.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::mandatory_system_gestures_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__navigation_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"navigationBars", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#navigationBars()>
pub fn WindowInsets_Type::navigation_bars() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__navigation_bars.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::navigation_bars_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__status_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"statusBars", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#statusBars()>
pub fn WindowInsets_Type::status_bars() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__status_bars.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::status_bars_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__system_bars : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"systemBars", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#systemBars()>
pub fn WindowInsets_Type::system_bars() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__system_bars.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::system_bars_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__system_gestures : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"systemGestures", b"()I", true,
)

///|
/// Returns an insets type representing the system gesture insets.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#systemGestures()>
pub fn WindowInsets_Type::system_gestures() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__system_gestures.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::system_gestures_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_window_insets_type__system_overlays : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"systemOverlays", b"()I", true,
)

///|
/// System overlays represent the insets caused by the system visible elements.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#systemOverlays()>
pub fn WindowInsets_Type::system_overlays() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_window_insets_type__system_overlays.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::system_overlays_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_window_insets_type__tappable_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/WindowInsets$Type", b"tappableElement", b"()I", true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/WindowInsets.Type#tappableElement()>
pub fn WindowInsets_Type::tappable_element() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_window_insets_type__tappable_element.invoke_static_i32_0()
  value
}

///|
pub fn WindowInsets_Type::tappable_element_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] WindowInsets_Type::cast(
  obj : T,
) -> WindowInsets_Type? {
  @JniRuntime.cast(obj.as_jobject())
}
