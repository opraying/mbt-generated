///|
/// Provides information about the range of values for a particular `MotionEvent` axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange>
/// java: android.view.InputDevice$MotionRange
pub struct InputDevice_MotionRange(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputDevice_MotionRange with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputDevice_MotionRange with fn from_jobject(
  obj,
) {
  InputDevice_MotionRange(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputDevice_MotionRange with fn static_class_name() {
  Some(b"android/view/InputDevice$MotionRange")
}

///|
pub impl Eq for InputDevice_MotionRange with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputDevice_MotionRange with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputDevice_MotionRange with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputDevice_MotionRange with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputDevice_MotionRange with Eq::{equal, not_equal}

///|
pub extend InputDevice_MotionRange with Hash::{hash_combine, hash}

///|
pub extend InputDevice_MotionRange with Show::{output, to_string}

///|
pub impl @debug.Debug for InputDevice_MotionRange with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputDevice_MotionRange",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputDevice_MotionRange with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputDevice_MotionRange {
  fn as_input_device_motion_range(Self) -> InputDevice_MotionRange
}

///|
pub impl IsInputDevice_MotionRange for InputDevice_MotionRange with fn as_input_device_motion_range(
  self,
) {
  self
}

///|
pub extend InputDevice_MotionRange with IsInputDevice_MotionRange::{
  as_input_device_motion_range,
}

///|
pub impl @JavaLang.IsObject for InputDevice_MotionRange with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputDevice_MotionRange with @JavaLang.IsObject::{as_object}

///|
let m_input_device_motion_range__axis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getAxis", b"()I", false,
)

///|
/// Gets the axis id.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getAxis()>
pub fn InputDevice_MotionRange::axis(self : InputDevice_MotionRange) -> Int32 {
  let value = m_input_device_motion_range__axis.invoke_i32_0(self.0)
  value
}

///|
let m_input_device_motion_range__flat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getFlat", b"()F", false,
)

///|
/// Gets the extent of the center flat position with respect to this axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getFlat()>
pub fn InputDevice_MotionRange::flat(self : InputDevice_MotionRange) -> Float {
  let value = m_input_device_motion_range__flat.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__fuzz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getFuzz", b"()F", false,
)

///|
/// Gets the error tolerance for input device measurements with respect to this axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getFuzz()>
pub fn InputDevice_MotionRange::fuzz(self : InputDevice_MotionRange) -> Float {
  let value = m_input_device_motion_range__fuzz.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__is_from_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"isFromSource", b"(I)Z", false,
)

///|
/// Determines whether the event is from the given source.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#isFromSource(int)>
pub fn InputDevice_MotionRange::is_from_source(
  self : InputDevice_MotionRange,
  source : Int32,
) -> Bool {
  let value = m_input_device_motion_range__is_from_source.invoke_bool_i32(
    self.0,
    source,
  )
  value
}

///|
let m_input_device_motion_range__max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getMax", b"()F", false,
)

///|
/// Gets the inclusive maximum value for the axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getMax()>
pub fn InputDevice_MotionRange::max(self : InputDevice_MotionRange) -> Float {
  let value = m_input_device_motion_range__max.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__min : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getMin", b"()F", false,
)

///|
/// Gets the inclusive minimum value for the axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getMin()>
pub fn InputDevice_MotionRange::min(self : InputDevice_MotionRange) -> Float {
  let value = m_input_device_motion_range__min.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__range : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getRange", b"()F", false,
)

///|
/// Gets the range of the axis (difference between maximum and minimum).
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getRange()>
pub fn InputDevice_MotionRange::range(self : InputDevice_MotionRange) -> Float {
  let value = m_input_device_motion_range__range.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__resolution : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getResolution", b"()F", false,
)

///|
/// Gets the resolution for input device measurements with respect to this axis.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getResolution()>
pub fn InputDevice_MotionRange::resolution(
  self : InputDevice_MotionRange,
) -> Float {
  let value = m_input_device_motion_range__resolution.invoke_f32_0(self.0)
  value
}

///|
let m_input_device_motion_range__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputDevice$MotionRange", b"getSource", b"()I", false,
)

///|
/// Gets the source for which the axis is defined.
/// Docs: <https://developer.android.com/reference/android/view/InputDevice.MotionRange#getSource()>
pub fn InputDevice_MotionRange::source(self : InputDevice_MotionRange) -> Int32 {
  let value = m_input_device_motion_range__source.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InputDevice_MotionRange::cast(
  obj : T,
) -> InputDevice_MotionRange? {
  @JniRuntime.cast(obj.as_jobject())
}
