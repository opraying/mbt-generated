///|
/// Android magnifier widget.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier>
/// java: android.widget.Magnifier
pub struct Magnifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Magnifier with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Magnifier with fn from_jobject(obj) {
  Magnifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for Magnifier with fn static_class_name() {
  Some(b"android/widget/Magnifier")
}

///|
pub impl Eq for Magnifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Magnifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Magnifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Magnifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Magnifier with Eq::{equal, not_equal}

///|
pub extend Magnifier with Hash::{hash_combine, hash}

///|
pub extend Magnifier with Show::{output, to_string}

///|
pub impl @debug.Debug for Magnifier with fn to_repr(self) {
  @debug.Repr::opaque_("Magnifier", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Magnifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsMagnifier {
  fn as_magnifier(Self) -> Magnifier
}

///|
pub impl IsMagnifier for Magnifier with fn as_magnifier(self) {
  self
}

///|
pub extend Magnifier with IsMagnifier::{as_magnifier}

///|
pub impl @JavaLang.IsObject for Magnifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Magnifier with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#SOURCE_BOUND_MAX_IN_SURFACE>
pub const Magnifier_SOURCE_BOUND_MAX_IN_SURFACE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#SOURCE_BOUND_MAX_VISIBLE>
pub const Magnifier_SOURCE_BOUND_MAX_VISIBLE : Int32 = 1

///|
let m_magnifier__corner_radius : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getCornerRadius", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getCornerRadius()>
pub fn Magnifier::corner_radius(
  self : Magnifier,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__corner_radius.invoke_f32_0(self.0)
  value
}

///|
pub fn Magnifier::corner_radius_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__default_horizontal_source_to_magnifier_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getDefaultHorizontalSourceToMagnifierOffset", b"()I",
  false,
)

///|
/// Returns the horizontal offset, in pixels, to be applied to the source center position to obtain the magnifier center position when `#show(float, float)` is called.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getDefaultHorizontalSourceToMagnifierOffset()>
pub fn Magnifier::default_horizontal_source_to_magnifier_offset(
  self : Magnifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__default_horizontal_source_to_magnifier_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn Magnifier::default_horizontal_source_to_magnifier_offset_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__default_vertical_source_to_magnifier_offset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getDefaultVerticalSourceToMagnifierOffset", b"()I",
  false,
)

///|
/// Returns the vertical offset, in pixels, to be applied to the source center position to obtain the magnifier center position when `#show(float, float)` is called.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getDefaultVerticalSourceToMagnifierOffset()>
pub fn Magnifier::default_vertical_source_to_magnifier_offset(
  self : Magnifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__default_vertical_source_to_magnifier_offset.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn Magnifier::default_vertical_source_to_magnifier_offset_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__dismiss : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"dismiss", b"()V", false,
)

///|
/// Dismisses the magnifier from the screen.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#dismiss()>
pub fn Magnifier::dismiss(self : Magnifier) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_magnifier__dismiss.invoke_void_0(self.0)
}

///|
pub fn Magnifier::dismiss_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__elevation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getElevation", b"()F", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getElevation()>
pub fn Magnifier::elevation(
  self : Magnifier,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__elevation.invoke_f32_0(self.0)
  value
}

///|
pub fn Magnifier::elevation_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getHeight", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getHeight()>
pub fn Magnifier::height(self : Magnifier) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_magnifier__height.invoke_i32_0(self.0)
  value
}

///|
pub fn Magnifier::height_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__is_clipping_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"isClippingEnabled", b"()Z", false,
)

///|
/// Returns whether the magnifier position will be adjusted such that the magnifier will be fully within the bounds of the main application window, by also avoiding any overlap with system
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#isClippingEnabled()>
pub fn Magnifier::is_clipping_enabled(
  self : Magnifier,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__is_clipping_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn Magnifier::is_clipping_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"<init>", b"(Landroid/view/View;)V", false,
)

///|
/// Initializes a magnifier.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#Magnifier(android.view.View)>
pub fn[T : @AndroidView.IsView] Magnifier::new(
  view : T,
) -> Magnifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_magnifier__new.invoke_new_obj(view.as_view().as_jobject())
  match made {
    Some(obj) => Magnifier::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Magnifier::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn Magnifier::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__overlay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getOverlay", b"()Landroid/graphics/drawable/Drawable;",
  false,
)

///|
/// Returns the overlay to be drawn on the top of the magnifier, or `null` if no overlay should be drawn.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getOverlay()>
pub fn Magnifier::overlay(
  self : Magnifier,
) -> @AndroidGraphicsDrawable.Drawable? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__overlay.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphicsDrawable.Drawable::from_jobject(obj))
  }
}

///|
pub fn Magnifier::overlay_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getPosition", b"()Landroid/graphics/Point;", false,
)

///|
/// Returns the top left coordinates of the magnifier, relative to the main application window.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getPosition()>
pub fn Magnifier::position(
  self : Magnifier,
) -> @AndroidGraphics.Point? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
pub fn Magnifier::position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__set_zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"setZoom", b"(F)V", false,
)

///|
/// Sets the zoom to be applied to the chosen content before being copied to the magnifier popup.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#setZoom(float)>
pub fn Magnifier::set_zoom(
  self : Magnifier,
  zoom : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_magnifier__set_zoom.invoke_void_f32(self.0, zoom)
}

///|
pub fn Magnifier::set_zoom_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__show : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"show", b"(FF)V", false,
)

///|
/// Shows the magnifier on the screen.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#show(float,%20float)>
pub fn Magnifier::show(
  self : Magnifier,
  source_center_x : Float,
  source_center_y : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_magnifier__show.invoke_void_f32_f32(
    self.0,
    source_center_x,
    source_center_y,
  )
}

///|
pub fn Magnifier::show_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__show_float_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"show", b"(FFFF)V", false,
)

///|
/// Shows the magnifier on the screen at a position that is independent from its content position.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#show(float,%20float,%20float,%20float)>
pub fn Magnifier::show_float_float(
  self : Magnifier,
  source_center_x : Float,
  source_center_y : Float,
  magnifier_center_x : Float,
  magnifier_center_y : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_magnifier__show_float_float.invoke_void_f32_f32_f32_f32(
    self.0,
    source_center_x,
    source_center_y,
    magnifier_center_x,
    magnifier_center_y,
  )
}

///|
pub fn Magnifier::show_float_float_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__source_height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getSourceHeight", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getSourceHeight()>
pub fn Magnifier::source_height(
  self : Magnifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__source_height.invoke_i32_0(self.0)
  value
}

///|
pub fn Magnifier::source_height_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__source_position : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getSourcePosition", b"()Landroid/graphics/Point;",
  false,
)

///|
/// Returns the top left coordinates of the magnifier source (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getSourcePosition()>
pub fn Magnifier::source_position(
  self : Magnifier,
) -> @AndroidGraphics.Point? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__source_position.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.Point::from_jobject(obj))
  }
}

///|
pub fn Magnifier::source_position_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__source_width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getSourceWidth", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getSourceWidth()>
pub fn Magnifier::source_width(
  self : Magnifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_magnifier__source_width.invoke_i32_0(self.0)
  value
}

///|
pub fn Magnifier::source_width_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_magnifier__update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"update", b"()V", false,
)

///|
/// Asks the magnifier to update its content.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#update()>
pub fn Magnifier::update(self : Magnifier) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_magnifier__update.invoke_void_0(self.0)
}

///|
pub fn Magnifier::update_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getWidth", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getWidth()>
pub fn Magnifier::width(self : Magnifier) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_magnifier__width.invoke_i32_0(self.0)
  value
}

///|
pub fn Magnifier::width_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_magnifier__zoom : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/widget/Magnifier", b"getZoom", b"()F", false,
)

///|
/// Returns the zoom to be applied to the magnified view region copied to the magnifier.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/widget/Magnifier#getZoom()>
pub fn Magnifier::zoom(self : Magnifier) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_magnifier__zoom.invoke_f32_0(self.0)
  value
}

///|
pub fn Magnifier::zoom_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] Magnifier::cast(obj : T) -> Magnifier? {
  @JniRuntime.cast(obj.as_jobject())
}
