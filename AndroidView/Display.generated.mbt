///|
/// Provides information about the size and density of a logical display.
/// Docs: <https://developer.android.com/reference/android/view/Display>
/// java: android.view.Display
pub struct Display(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Display with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Display with fn from_jobject(obj) {
  Display(obj)
}

///|
pub impl @JniRuntime.JavaObject for Display with fn static_class_name() {
  Some(b"android/view/Display")
}

///|
pub impl Eq for Display with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Display with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Display with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Display with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Display with Eq::{equal, not_equal}

///|
pub extend Display with Hash::{hash_combine, hash}

///|
pub extend Display with Show::{output, to_string}

///|
pub impl @debug.Debug for Display with fn to_repr(self) {
  @debug.Repr::opaque_("Display", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Display with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplay {
  fn as_display(Self) -> Display
}

///|
pub impl IsDisplay for Display with fn as_display(self) {
  self
}

///|
pub extend Display with IsDisplay::{as_display}

///|
pub impl @JavaLang.IsObject for Display with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Display with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#DEFAULT_DISPLAY>
pub const Display_DEFAULT_DISPLAY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#FLAG_PRESENTATION>
pub const Display_FLAG_PRESENTATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#FLAG_PRIVATE>
pub const Display_FLAG_PRIVATE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#FLAG_ROUND>
pub const Display_FLAG_ROUND : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#FLAG_SECURE>
pub const Display_FLAG_SECURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#FLAG_SUPPORTS_PROTECTED_BUFFERS>
pub const Display_FLAG_SUPPORTS_PROTECTED_BUFFERS : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#INVALID_DISPLAY>
pub const Display_INVALID_DISPLAY : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_DOZE>
pub const Display_STATE_DOZE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_DOZE_SUSPEND>
pub const Display_STATE_DOZE_SUSPEND : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_OFF>
pub const Display_STATE_OFF : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_ON>
pub const Display_STATE_ON : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_ON_SUSPEND>
pub const Display_STATE_ON_SUSPEND : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_UNKNOWN>
pub const Display_STATE_UNKNOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#STATE_VR>
pub const Display_STATE_VR : Int32 = 5

///|
let m_display__app_vsync_offset_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getAppVsyncOffsetNanos", b"()J", false,
)

///|
/// Gets the app VSYNC offset, in nanoseconds.
/// Docs: <https://developer.android.com/reference/android/view/Display#getAppVsyncOffsetNanos()>
pub fn Display::app_vsync_offset_nanos(self : Display) -> Int64 {
  let value = m_display__app_vsync_offset_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_display__cutout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getCutout", b"()Landroid/view/DisplayCutout;", false,
)

///|
/// Returns the `DisplayCutout`, or `null` if there is none.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getCutout()>
pub fn Display::cutout(
  self : Display,
) -> DisplayCutout? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display__cutout.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(DisplayCutout::from_jobject(obj))
  }
}

///|
pub fn Display::cutout_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display__device_product_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getDeviceProductInfo", b"()Landroid/hardware/display/DeviceProductInfo;",
  false,
)

///|
/// Returns the product-specific information about the display or the directly connected device on the display chain.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getDeviceProductInfo()>
pub fn Display::device_product_info(
  self : Display,
) -> @AndroidHardwareDisplay.DeviceProductInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_display__device_product_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidHardwareDisplay.DeviceProductInfo::from_jobject(obj))
  }
}

///|
pub fn Display::device_product_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_display__display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getDisplayId", b"()I", false,
)

///|
/// Gets the display id.
/// Docs: <https://developer.android.com/reference/android/view/Display#getDisplayId()>
pub fn Display::display_id(self : Display) -> Int32 {
  let value = m_display__display_id.invoke_i32_0(self.0)
  value
}

///|
let m_display__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getFlags", b"()I", false,
)

///|
/// Returns a combination of flags that describe the capabilities of the display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getFlags()>
pub fn Display::flags(self : Display) -> Int32 {
  let value = m_display__flags.invoke_i32_0(self.0)
  value
}

///|
let m_display__get_current_size_range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getCurrentSizeRange", b"(Landroid/graphics/Point;Landroid/graphics/Point;)V",
  false,
)

///|
/// Return the range of display sizes an application can expect to encounter under normal operation, as long as there is no physical change in screen size.
/// Docs: <https://developer.android.com/reference/android/view/Display#getCurrentSizeRange(android.graphics.Point,%20android.graphics.Point)>
pub fn[T0 : @AndroidGraphics.IsPoint, T1 : @AndroidGraphics.IsPoint] Display::get_current_size_range(
  self : Display,
  out_smallest_size : T0,
  out_largest_size : T1,
) -> Unit {
  m_display__get_current_size_range.invoke_void_obj_obj(
    self.0,
    out_smallest_size.as_point().as_jobject(),
    out_largest_size.as_point().as_jobject(),
  )
}

///|
let m_display__get_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getMetrics", b"(Landroid/util/DisplayMetrics;)V", false,
)

///|
/// Gets the size and density of this display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getMetrics(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] Display::get_metrics(
  self : Display,
  out_metrics : T,
) -> Unit {
  m_display__get_metrics.invoke_void_obj(
    self.0,
    out_metrics.as_display_metrics().as_jobject(),
  )
}

///|
let m_display__get_real_metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRealMetrics", b"(Landroid/util/DisplayMetrics;)V",
  false,
)

///|
/// Gets the size of the largest region of the display accessible to an app in the current system state, without subtracting any window decor or applying scaling factors.
/// Docs: <https://developer.android.com/reference/android/view/Display#getRealMetrics(android.util.DisplayMetrics)>
pub fn[T : @AndroidUtil.IsDisplayMetrics] Display::get_real_metrics(
  self : Display,
  out_metrics : T,
) -> Unit {
  m_display__get_real_metrics.invoke_void_obj(
    self.0,
    out_metrics.as_display_metrics().as_jobject(),
  )
}

///|
let m_display__get_real_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRealSize", b"(Landroid/graphics/Point;)V", false,
)

///|
/// Gets the size of the largest region of the display accessible to an app in the current system state, without subtracting any window decor or applying scaling factors.
/// Docs: <https://developer.android.com/reference/android/view/Display#getRealSize(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] Display::get_real_size(
  self : Display,
  out_size : T,
) -> Unit {
  m_display__get_real_size.invoke_void_obj(
    self.0,
    out_size.as_point().as_jobject(),
  )
}

///|
let m_display__get_rect_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRectSize", b"(Landroid/graphics/Rect;)V", false,
)

///|
/// Gets the size of the display as a rectangle, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/Display#getRectSize(android.graphics.Rect)>
pub fn[T : @AndroidGraphics.IsRect] Display::get_rect_size(
  self : Display,
  out_size : T,
) -> Unit {
  m_display__get_rect_size.invoke_void_obj(
    self.0,
    out_size.as_rect().as_jobject(),
  )
}

///|
let m_display__get_rounded_corner : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRoundedCorner", b"(I)Landroid/view/RoundedCorner;",
  false,
)

///|
/// Returns the `RoundedCorner` of the given position if there is one.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getRoundedCorner(int)>
pub fn Display::get_rounded_corner(
  self : Display,
  position : Int32,
) -> RoundedCorner? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_display__get_rounded_corner.invoke_obj_i32(self.0, position)
  match value {
    None => None
    Some(obj) => Some(RoundedCorner::from_jobject(obj))
  }
}

///|
pub fn Display::get_rounded_corner_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_display__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getSize", b"(Landroid/graphics/Point;)V", false,
)

///|
/// Gets the size of the display in pixels.
/// Docs: <https://developer.android.com/reference/android/view/Display#getSize(android.graphics.Point)>
pub fn[T : @AndroidGraphics.IsPoint] Display::get_size(
  self : Display,
  out_size : T,
) -> Unit {
  m_display__get_size.invoke_void_obj(self.0, out_size.as_point().as_jobject())
}

///|
let m_display__hdr_capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getHdrCapabilities", b"()Landroid/view/Display$HdrCapabilities;",
  false,
)

///|
/// Returns the current display mode's HDR capabilities.
/// Docs: <https://developer.android.com/reference/android/view/Display#getHdrCapabilities()>
pub fn Display::hdr_capabilities(self : Display) -> Display_HdrCapabilities? {
  let value = m_display__hdr_capabilities.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Display_HdrCapabilities::from_jobject(obj))
  }
}

///|
let m_display__hdr_sdr_ratio : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getHdrSdrRatio", b"()F", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getHdrSdrRatio()>
pub fn Display::hdr_sdr_ratio(
  self : Display,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display__hdr_sdr_ratio.invoke_f32_0(self.0)
  value
}

///|
pub fn Display::hdr_sdr_ratio_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getHeight", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#getHeight()>
pub fn Display::height(self : Display) -> Int32 {
  let value = m_display__height.invoke_i32_0(self.0)
  value
}

///|
let m_display__is_hdr : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"isHdr", b"()Z", false,
)

///|
/// Returns whether this display supports any HDR type.
/// Docs: <https://developer.android.com/reference/android/view/Display#isHdr()>
pub fn Display::is_hdr(self : Display) -> Bool {
  let value = m_display__is_hdr.invoke_bool_0(self.0)
  value
}

///|
let m_display__is_hdr_sdr_ratio_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"isHdrSdrRatioAvailable", b"()Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#isHdrSdrRatioAvailable()>
pub fn Display::is_hdr_sdr_ratio_available(
  self : Display,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display__is_hdr_sdr_ratio_available.invoke_bool_0(self.0)
  value
}

///|
pub fn Display::is_hdr_sdr_ratio_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display__is_minimal_post_processing_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"isMinimalPostProcessingSupported", b"()Z", false,
)

///|
/// Returns true if the connected display can be switched into a mode with minimal post processing.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#isMinimalPostProcessingSupported()>
pub fn Display::is_minimal_post_processing_supported(
  self : Display,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_display__is_minimal_post_processing_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn Display::is_minimal_post_processing_supported_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_display__is_valid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"isValid", b"()Z", false,
)

///|
/// Returns true if this display is still valid, false if the display has been removed.
/// Docs: <https://developer.android.com/reference/android/view/Display#isValid()>
pub fn Display::is_valid(self : Display) -> Bool {
  let value = m_display__is_valid.invoke_bool_0(self.0)
  value
}

///|
let m_display__is_wide_color_gamut : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"isWideColorGamut", b"()Z", false,
)

///|
/// Returns whether this display can be used to display wide color gamut content.
/// Docs: <https://developer.android.com/reference/android/view/Display#isWideColorGamut()>
pub fn Display::is_wide_color_gamut(self : Display) -> Bool {
  let value = m_display__is_wide_color_gamut.invoke_bool_0(self.0)
  value
}

///|
let m_display__mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getMode", b"()Landroid/view/Display$Mode;", false,
)

///|
/// Returns the active mode of the display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getMode()>
pub fn Display::mode(self : Display) -> Display_Mode? {
  let value = m_display__mode.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Display_Mode::from_jobject(obj))
  }
}

///|
let m_display__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Gets the name of the display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getName()>
pub fn Display::name(self : Display) -> String? {
  let value = m_display__name.invoke_string_0(self.0)
  value
}

///|
let m_display__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getOrientation", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#getOrientation()>
pub fn Display::orientation(self : Display) -> Int32 {
  let value = m_display__orientation.invoke_i32_0(self.0)
  value
}

///|
let m_display__overlay_support : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getOverlaySupport", b"()Landroid/hardware/OverlayProperties;",
  false,
)

///|
/// Returns the `OverlayProperties` of the display.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getOverlaySupport()>
pub fn Display::overlay_support(
  self : Display,
) -> @AndroidHardware.OverlayProperties raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_display__overlay_support.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardware.OverlayProperties::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => @AndroidHardware.OverlayProperties::from_jobject(obj)
  }
}

///|
pub fn Display::overlay_support_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_display__pixel_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getPixelFormat", b"()I", false,
)

///|
/// Gets the pixel format of the display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getPixelFormat()>
pub fn Display::pixel_format(self : Display) -> Int32 {
  let value = m_display__pixel_format.invoke_i32_0(self.0)
  value
}

///|
let m_display__preferred_wide_gamut_color_space : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getPreferredWideGamutColorSpace", b"()Landroid/graphics/ColorSpace;",
  false,
)

///|
/// Returns the preferred wide color space of the Display.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getPreferredWideGamutColorSpace()>
pub fn Display::preferred_wide_gamut_color_space(
  self : Display,
) -> @AndroidGraphics.ColorSpace? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_display__preferred_wide_gamut_color_space.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidGraphics.ColorSpace::from_jobject(obj))
  }
}

///|
pub fn Display::preferred_wide_gamut_color_space_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_display__presentation_deadline_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getPresentationDeadlineNanos", b"()J", false,
)

///|
/// This is how far in advance a buffer must be queued for presentation at a given time.
/// Docs: <https://developer.android.com/reference/android/view/Display#getPresentationDeadlineNanos()>
pub fn Display::presentation_deadline_nanos(self : Display) -> Int64 {
  let value = m_display__presentation_deadline_nanos.invoke_i64_0(self.0)
  value
}

///|
let m_display__refresh_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRefreshRate", b"()F", false,
)

///|
/// Gets the refresh rate of this display in frames per second.
/// Docs: <https://developer.android.com/reference/android/view/Display#getRefreshRate()>
pub fn Display::refresh_rate(self : Display) -> Float {
  let value = m_display__refresh_rate.invoke_f32_0(self.0)
  value
}

///|
let m_display__register_hdr_sdr_ratio_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"registerHdrSdrRatioChangedListener", b"(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V",
  false,
)

///|
/// Registers a listener that will be invoked whenever the display's hdr/sdr ratio has changed.
/// signature: (Ljava/util/concurrent/Executor;Ljava/util/function/Consumer<Landroid/view/Display;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#registerHdrSdrRatioChangedListener(java.util.concurrent.Executor,%20java.util.function.Consumer)>
pub fn[T0 : @JavaUtilConcurrent.IsExecutor, T1 : @JavaUtilFunction.IsConsumer] Display::register_hdr_sdr_ratio_changed_listener(
  self : Display,
  executor : T0,
  listener : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_display__register_hdr_sdr_ratio_changed_listener.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn Display::register_hdr_sdr_ratio_changed_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display__rotation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getRotation", b"()I", false,
)

///|
/// Returns the rotation of the screen from its "natural" orientation.
/// Docs: <https://developer.android.com/reference/android/view/Display#getRotation()>
pub fn Display::rotation(self : Display) -> Int32 {
  let value = m_display__rotation.invoke_i32_0(self.0)
  value
}

///|
let m_display__shape : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getShape", b"()Landroid/view/DisplayShape;", false,
)

///|
/// Returns the `DisplayShape` which is based on display coordinates.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#getShape()>
pub fn Display::shape(
  self : Display,
) -> DisplayShape raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_display__shape.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DisplayShape::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DisplayShape::from_jobject(obj)
  }
}

///|
pub fn Display::shape_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getState", b"()I", false,
)

///|
/// Gets the state of the display, such as whether it is on or off.
/// Docs: <https://developer.android.com/reference/android/view/Display#getState()>
pub fn Display::state(self : Display) -> Int32 {
  let value = m_display__state.invoke_i32_0(self.0)
  value
}

///|
let m_display__supported_modes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getSupportedModes", b"()[Landroid/view/Display$Mode;",
  false,
)

///|
/// Gets the supported modes of this display.
/// Docs: <https://developer.android.com/reference/android/view/Display#getSupportedModes()>
pub fn Display::supported_modes(
  self : Display,
) -> @JniRuntime.JObjectArray[Display_Mode]? {
  let value = m_display__supported_modes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_display__supported_refresh_rates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getSupportedRefreshRates", b"()[F", false,
)

///|
/// Get the supported refresh rates of this display in frames per second.
/// Docs: <https://developer.android.com/reference/android/view/Display#getSupportedRefreshRates()>
pub fn Display::supported_refresh_rates(
  self : Display,
) -> @JniRuntime.JFloatArray? {
  let value = m_display__supported_refresh_rates.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JFloatArray::from_jobject(obj))
  }
}

///|
let m_display__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#toString()>
pub fn Display::to_string_(self : Display) -> String? {
  let value = m_display__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_display__unregister_hdr_sdr_ratio_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"unregisterHdrSdrRatioChangedListener", b"(Ljava/util/function/Consumer;)V",
  false,
)

///|
/// signature: (Ljava/util/function/Consumer<Landroid/view/Display;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/Display#unregisterHdrSdrRatioChangedListener(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] Display::unregister_hdr_sdr_ratio_changed_listener(
  self : Display,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_display__unregister_hdr_sdr_ratio_changed_listener.invoke_void_obj(
    self.0,
    listener.as_consumer().as_jobject(),
  )
}

///|
pub fn Display::unregister_hdr_sdr_ratio_changed_listener_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_display__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/Display", b"getWidth", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/Display#getWidth()>
pub fn Display::width(self : Display) -> Int32 {
  let value = m_display__width.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Display::cast(obj : T) -> Display? {
  @JniRuntime.cast(obj.as_jobject())
}
