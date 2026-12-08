///|
/// Contains methods to standard constants used in the UI for timeouts, sizes, and distances.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration>
/// java: android.view.ViewConfiguration
pub struct ViewConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ViewConfiguration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ViewConfiguration with fn from_jobject(obj) {
  ViewConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for ViewConfiguration with fn static_class_name() {
  Some(b"android/view/ViewConfiguration")
}

///|
pub impl Eq for ViewConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ViewConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ViewConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ViewConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ViewConfiguration with Eq::{equal, not_equal}

///|
pub extend ViewConfiguration with Hash::{hash_combine, hash}

///|
pub extend ViewConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for ViewConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ViewConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ViewConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsViewConfiguration {
  fn as_view_configuration(Self) -> ViewConfiguration
}

///|
pub impl IsViewConfiguration for ViewConfiguration with fn as_view_configuration(
  self,
) {
  self
}

///|
pub extend ViewConfiguration with IsViewConfiguration::{as_view_configuration}

///|
pub impl @JavaLang.IsObject for ViewConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ViewConfiguration with @JavaLang.IsObject::{as_object}

///|
let m_view_configuration__ambiguous_gesture_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getAmbiguousGestureMultiplier", b"()F", true,
)

///|
/// The multiplication factor for inhibiting default gestures.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getAmbiguousGestureMultiplier()>
pub fn ViewConfiguration::ambiguous_gesture_multiplier() -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view_configuration__ambiguous_gesture_multiplier.invoke_static_f32_0()
  value
}

///|
pub fn ViewConfiguration::ambiguous_gesture_multiplier_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_configuration__default_action_mode_hide_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getDefaultActionModeHideDuration", b"()J",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getDefaultActionModeHideDuration()>
pub fn ViewConfiguration::default_action_mode_hide_duration() -> Int64 {
  let value = m_view_configuration__default_action_mode_hide_duration.invoke_static_i64_0()
  value
}

///|
let m_view_configuration__double_tap_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getDoubleTapTimeout", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getDoubleTapTimeout()>
pub fn ViewConfiguration::double_tap_timeout() -> Int32 {
  let value = m_view_configuration__double_tap_timeout.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__edge_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getEdgeSlop", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getEdgeSlop()>
pub fn ViewConfiguration::edge_slop() -> Int32 {
  let value = m_view_configuration__edge_slop.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__fading_edge_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getFadingEdgeLength", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getFadingEdgeLength()>
pub fn ViewConfiguration::fading_edge_length() -> Int32 {
  let value = m_view_configuration__fading_edge_length.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"get", b"(Landroid/content/Context;)Landroid/view/ViewConfiguration;",
  true,
)

///|
/// Returns a configuration for the specified visual `Context`.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#get(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] ViewConfiguration::get(
  context : T,
) -> ViewConfiguration? {
  let value = m_view_configuration__get.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(ViewConfiguration::from_jobject(obj))
  }
}

///|
let m_view_configuration__get_scaled_maximum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMaximumFlingVelocity", b"(III)I",
  false,
)

///|
/// Maximum absolute value of velocity to initiate a fling for a motion generated by an `InputDevice` with an id of `inputDeviceId`, from an input `source` and on a given motion event `axis`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMaximumFlingVelocity(int,%20int,%20int)>
pub fn ViewConfiguration::get_scaled_maximum_fling_velocity(
  self : ViewConfiguration,
  input_device_id : Int32,
  axis : Int32,
  source : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_view_configuration__get_scaled_maximum_fling_velocity.borrow_args(
    3,
  )
  args.set_i32(0, input_device_id)
  args.set_i32(1, axis)
  args.set_i32(2, source)
  let value = m_view_configuration__get_scaled_maximum_fling_velocity.invoke_i32(
    self.0,
    args,
  )
  m_view_configuration__get_scaled_maximum_fling_velocity.release_args()
  value
}

///|
pub fn ViewConfiguration::get_scaled_maximum_fling_velocity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_configuration__get_scaled_minimum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMinimumFlingVelocity", b"(III)I",
  false,
)

///|
/// Minimum absolute value of velocity to initiate a fling for a motion generated by an `InputDevice` with an id of `inputDeviceId`, from an input `source` and on a given motion event `axis`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMinimumFlingVelocity(int,%20int,%20int)>
pub fn ViewConfiguration::get_scaled_minimum_fling_velocity(
  self : ViewConfiguration,
  input_device_id : Int32,
  axis : Int32,
  source : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_view_configuration__get_scaled_minimum_fling_velocity.borrow_args(
    3,
  )
  args.set_i32(0, input_device_id)
  args.set_i32(1, axis)
  args.set_i32(2, source)
  let value = m_view_configuration__get_scaled_minimum_fling_velocity.invoke_i32(
    self.0,
    args,
  )
  m_view_configuration__get_scaled_minimum_fling_velocity.release_args()
  value
}

///|
pub fn ViewConfiguration::get_scaled_minimum_fling_velocity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_configuration__global_action_key_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getGlobalActionKeyTimeout", b"()J", true,
)

///|
/// The amount of time a user needs to press the relevant key to bring up the global actions dialog.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getGlobalActionKeyTimeout()>
pub fn ViewConfiguration::global_action_key_timeout() -> Int64 {
  let value = m_view_configuration__global_action_key_timeout.invoke_static_i64_0()
  value
}

///|
let m_view_configuration__has_permanent_menu_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"hasPermanentMenuKey", b"()Z", false,
)

///|
/// Report if the device has a permanent menu key available to the user.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#hasPermanentMenuKey()>
pub fn ViewConfiguration::has_permanent_menu_key(
  self : ViewConfiguration,
) -> Bool {
  let value = m_view_configuration__has_permanent_menu_key.invoke_bool_0(self.0)
  value
}

///|
let m_view_configuration__jump_tap_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getJumpTapTimeout", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getJumpTapTimeout()>
pub fn ViewConfiguration::jump_tap_timeout() -> Int32 {
  let value = m_view_configuration__jump_tap_timeout.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__key_repeat_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getKeyRepeatDelay", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getKeyRepeatDelay()>
pub fn ViewConfiguration::key_repeat_delay() -> Int32 {
  let value = m_view_configuration__key_repeat_delay.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__key_repeat_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getKeyRepeatTimeout", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getKeyRepeatTimeout()>
pub fn ViewConfiguration::key_repeat_timeout() -> Int32 {
  let value = m_view_configuration__key_repeat_timeout.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__long_press_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getLongPressTimeout", b"()I", true,
)

///|
/// Used for both key and motion events.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getLongPressTimeout()>
pub fn ViewConfiguration::long_press_timeout() -> Int32 {
  let value = m_view_configuration__long_press_timeout.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__maximum_drawing_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getMaximumDrawingCacheSize", b"()I", true,
)

///|
/// The maximum drawing cache size expressed in bytes.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getMaximumDrawingCacheSize()>
pub fn ViewConfiguration::maximum_drawing_cache_size() -> Int32 {
  let value = m_view_configuration__maximum_drawing_cache_size.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__maximum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getMaximumFlingVelocity", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getMaximumFlingVelocity()>
pub fn ViewConfiguration::maximum_fling_velocity() -> Int32 {
  let value = m_view_configuration__maximum_fling_velocity.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__minimum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getMinimumFlingVelocity", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getMinimumFlingVelocity()>
pub fn ViewConfiguration::minimum_fling_velocity() -> Int32 {
  let value = m_view_configuration__minimum_fling_velocity.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__multi_press_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getMultiPressTimeout", b"()I", true,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getMultiPressTimeout()>
pub fn ViewConfiguration::multi_press_timeout() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_view_configuration__multi_press_timeout.invoke_static_i32_0()
  value
}

///|
pub fn ViewConfiguration::multi_press_timeout_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_view_configuration__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#ViewConfiguration()>
pub fn ViewConfiguration::new() -> ViewConfiguration {
  let made = m_view_configuration__new.invoke_new_0()
  match made {
    Some(obj) => ViewConfiguration::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ViewConfiguration::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_configuration__pressed_state_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getPressedStateDuration", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getPressedStateDuration()>
pub fn ViewConfiguration::pressed_state_duration() -> Int32 {
  let value = m_view_configuration__pressed_state_duration.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__scaled_ambiguous_gesture_multiplier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledAmbiguousGestureMultiplier", b"()F",
  false,
)

///|
/// The multiplication factor for inhibiting default gestures.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledAmbiguousGestureMultiplier()>
pub fn ViewConfiguration::scaled_ambiguous_gesture_multiplier(
  self : ViewConfiguration,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_view_configuration__scaled_ambiguous_gesture_multiplier.invoke_f32_0(
    self.0,
  )
  value
}

///|
pub fn ViewConfiguration::scaled_ambiguous_gesture_multiplier_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_view_configuration__scaled_double_tap_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledDoubleTapSlop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledDoubleTapSlop()>
pub fn ViewConfiguration::scaled_double_tap_slop(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_double_tap_slop.invoke_i32_0(self.0)
  value
}

///|
let m_view_configuration__scaled_edge_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledEdgeSlop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledEdgeSlop()>
pub fn ViewConfiguration::scaled_edge_slop(self : ViewConfiguration) -> Int32 {
  let value = m_view_configuration__scaled_edge_slop.invoke_i32_0(self.0)
  value
}

///|
let m_view_configuration__scaled_fading_edge_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledFadingEdgeLength", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledFadingEdgeLength()>
pub fn ViewConfiguration::scaled_fading_edge_length(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_fading_edge_length.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_handwriting_gesture_line_margin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledHandwritingGestureLineMargin", b"()I",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledHandwritingGestureLineMargin()>
pub fn ViewConfiguration::scaled_handwriting_gesture_line_margin(
  self : ViewConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view_configuration__scaled_handwriting_gesture_line_margin.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ViewConfiguration::scaled_handwriting_gesture_line_margin_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_configuration__scaled_handwriting_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledHandwritingSlop", b"()I", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledHandwritingSlop()>
pub fn ViewConfiguration::scaled_handwriting_slop(
  self : ViewConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_view_configuration__scaled_handwriting_slop.invoke_i32_0(self.0)
  value
}

///|
pub fn ViewConfiguration::scaled_handwriting_slop_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_view_configuration__scaled_horizontal_scroll_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledHorizontalScrollFactor", b"()F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledHorizontalScrollFactor()>
pub fn ViewConfiguration::scaled_horizontal_scroll_factor(
  self : ViewConfiguration,
) -> Float {
  let value = m_view_configuration__scaled_horizontal_scroll_factor.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_hover_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledHoverSlop", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledHoverSlop()>
pub fn ViewConfiguration::scaled_hover_slop(
  self : ViewConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view_configuration__scaled_hover_slop.invoke_i32_0(self.0)
  value
}

///|
pub fn ViewConfiguration::scaled_hover_slop_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view_configuration__scaled_maximum_drawing_cache_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMaximumDrawingCacheSize", b"()I",
  false,
)

///|
/// The maximum drawing cache size expressed in bytes.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMaximumDrawingCacheSize()>
pub fn ViewConfiguration::scaled_maximum_drawing_cache_size(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_maximum_drawing_cache_size.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_maximum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMaximumFlingVelocity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMaximumFlingVelocity()>
pub fn ViewConfiguration::scaled_maximum_fling_velocity(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_maximum_fling_velocity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_minimum_fling_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMinimumFlingVelocity", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMinimumFlingVelocity()>
pub fn ViewConfiguration::scaled_minimum_fling_velocity(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_minimum_fling_velocity.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_minimum_scaling_span : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledMinimumScalingSpan", b"()I", false,
)

///|
/// Retrieves the distance in pixels between touches that must be reached for a gesture to be interpreted as scaling.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledMinimumScalingSpan()>
pub fn ViewConfiguration::scaled_minimum_scaling_span(
  self : ViewConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_view_configuration__scaled_minimum_scaling_span.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ViewConfiguration::scaled_minimum_scaling_span_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_view_configuration__scaled_overfling_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledOverflingDistance", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledOverflingDistance()>
pub fn ViewConfiguration::scaled_overfling_distance(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_overfling_distance.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_overscroll_distance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledOverscrollDistance", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledOverscrollDistance()>
pub fn ViewConfiguration::scaled_overscroll_distance(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_overscroll_distance.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_paging_touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledPagingTouchSlop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledPagingTouchSlop()>
pub fn ViewConfiguration::scaled_paging_touch_slop(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_paging_touch_slop.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_scroll_bar_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledScrollBarSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledScrollBarSize()>
pub fn ViewConfiguration::scaled_scroll_bar_size(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_scroll_bar_size.invoke_i32_0(self.0)
  value
}

///|
let m_view_configuration__scaled_touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledTouchSlop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledTouchSlop()>
pub fn ViewConfiguration::scaled_touch_slop(self : ViewConfiguration) -> Int32 {
  let value = m_view_configuration__scaled_touch_slop.invoke_i32_0(self.0)
  value
}

///|
let m_view_configuration__scaled_vertical_scroll_factor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledVerticalScrollFactor", b"()F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledVerticalScrollFactor()>
pub fn ViewConfiguration::scaled_vertical_scroll_factor(
  self : ViewConfiguration,
) -> Float {
  let value = m_view_configuration__scaled_vertical_scroll_factor.invoke_f32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scaled_window_touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScaledWindowTouchSlop", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScaledWindowTouchSlop()>
pub fn ViewConfiguration::scaled_window_touch_slop(
  self : ViewConfiguration,
) -> Int32 {
  let value = m_view_configuration__scaled_window_touch_slop.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_view_configuration__scroll_bar_fade_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScrollBarFadeDuration", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScrollBarFadeDuration()>
pub fn ViewConfiguration::scroll_bar_fade_duration() -> Int32 {
  let value = m_view_configuration__scroll_bar_fade_duration.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__scroll_bar_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScrollBarSize", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScrollBarSize()>
pub fn ViewConfiguration::scroll_bar_size() -> Int32 {
  let value = m_view_configuration__scroll_bar_size.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__scroll_default_delay : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScrollDefaultDelay", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScrollDefaultDelay()>
pub fn ViewConfiguration::scroll_default_delay() -> Int32 {
  let value = m_view_configuration__scroll_default_delay.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__scroll_friction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getScrollFriction", b"()F", true,
)

///|
/// The amount of friction applied to scrolls and flings.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getScrollFriction()>
pub fn ViewConfiguration::scroll_friction() -> Float {
  let value = m_view_configuration__scroll_friction.invoke_static_f32_0()
  value
}

///|
let m_view_configuration__should_show_menu_shortcuts_when_keyboard_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"shouldShowMenuShortcutsWhenKeyboardPresent",
  b"()Z", false,
)

///|
/// Check if shortcuts should be displayed in menus.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#shouldShowMenuShortcutsWhenKeyboardPresent()>
pub fn ViewConfiguration::should_show_menu_shortcuts_when_keyboard_present(
  self : ViewConfiguration,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_view_configuration__should_show_menu_shortcuts_when_keyboard_present.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn ViewConfiguration::should_show_menu_shortcuts_when_keyboard_present_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_view_configuration__tap_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getTapTimeout", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getTapTimeout()>
pub fn ViewConfiguration::tap_timeout() -> Int32 {
  let value = m_view_configuration__tap_timeout.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getTouchSlop", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getTouchSlop()>
pub fn ViewConfiguration::touch_slop() -> Int32 {
  let value = m_view_configuration__touch_slop.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__window_touch_slop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getWindowTouchSlop", b"()I", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getWindowTouchSlop()>
pub fn ViewConfiguration::window_touch_slop() -> Int32 {
  let value = m_view_configuration__window_touch_slop.invoke_static_i32_0()
  value
}

///|
let m_view_configuration__zoom_controls_timeout : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/ViewConfiguration", b"getZoomControlsTimeout", b"()J", true,
)

///|
/// The amount of time that the zoom controls should be displayed on the screen expressed in milliseconds.
/// Docs: <https://developer.android.com/reference/android/view/ViewConfiguration#getZoomControlsTimeout()>
pub fn ViewConfiguration::zoom_controls_timeout() -> Int64 {
  let value = m_view_configuration__zoom_controls_timeout.invoke_static_i64_0()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ViewConfiguration::cast(
  obj : T,
) -> ViewConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
