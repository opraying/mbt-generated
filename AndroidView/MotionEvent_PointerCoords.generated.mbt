///|
/// Transfer object for pointer coordinates.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords>
/// java: android.view.MotionEvent$PointerCoords
pub struct MotionEvent_PointerCoords(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerCoords with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerCoords with fn from_jobject(
  obj,
) {
  MotionEvent_PointerCoords(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent_PointerCoords with fn static_class_name() {
  Some(b"android/view/MotionEvent$PointerCoords")
}

///|
pub impl Eq for MotionEvent_PointerCoords with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionEvent_PointerCoords with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionEvent_PointerCoords with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionEvent_PointerCoords with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionEvent_PointerCoords with Eq::{equal, not_equal}

///|
pub extend MotionEvent_PointerCoords with Hash::{hash_combine, hash}

///|
pub extend MotionEvent_PointerCoords with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionEvent_PointerCoords with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MotionEvent_PointerCoords",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MotionEvent_PointerCoords with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionEvent_PointerCoords {
  fn as_motion_event_pointer_coords(Self) -> MotionEvent_PointerCoords
}

///|
pub impl IsMotionEvent_PointerCoords for MotionEvent_PointerCoords with fn as_motion_event_pointer_coords(
  self,
) {
  self
}

///|
pub extend MotionEvent_PointerCoords with IsMotionEvent_PointerCoords::{
  as_motion_event_pointer_coords,
}

///|
pub impl @JavaLang.IsObject for MotionEvent_PointerCoords with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MotionEvent_PointerCoords with @JavaLang.IsObject::{as_object}

///|
let f_motion_event_pointer_coords__orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"orientation", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#orientation>
pub fn MotionEvent_PointerCoords::get_orientation(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__orientation.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_orientation(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__orientation.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__pressure : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"pressure", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#pressure>
pub fn MotionEvent_PointerCoords::get_pressure(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__pressure.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_pressure(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__pressure.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__size : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"size", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#size>
pub fn MotionEvent_PointerCoords::get_size(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__size.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_size(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__size.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__tool_major : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"toolMajor", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#toolMajor>
pub fn MotionEvent_PointerCoords::get_tool_major(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__tool_major.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_tool_major(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__tool_major.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__tool_minor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"toolMinor", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#toolMinor>
pub fn MotionEvent_PointerCoords::get_tool_minor(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__tool_minor.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_tool_minor(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__tool_minor.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__touch_major : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"touchMajor", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#touchMajor>
pub fn MotionEvent_PointerCoords::get_touch_major(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__touch_major.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_touch_major(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__touch_major.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__touch_minor : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"touchMinor", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#touchMinor>
pub fn MotionEvent_PointerCoords::get_touch_minor(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__touch_minor.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_touch_minor(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__touch_minor.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"x", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#x>
pub fn MotionEvent_PointerCoords::get_x(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__x.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_x(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__x.set_f32(self.0, value)
}

///|
let f_motion_event_pointer_coords__y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent$PointerCoords", b"y", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#y>
pub fn MotionEvent_PointerCoords::get_y(
  self : MotionEvent_PointerCoords,
) -> Float {
  f_motion_event_pointer_coords__y.get_f32(self.0)
}

///|
pub fn MotionEvent_PointerCoords::set_y(
  self : MotionEvent_PointerCoords,
  value : Float,
) -> Unit {
  f_motion_event_pointer_coords__y.set_f32(self.0, value)
}

///|
let m_motion_event_pointer_coords__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"clear", b"()V", false,
)

///|
/// Clears the contents of this object.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#clear()>
pub fn MotionEvent_PointerCoords::clear(
  self : MotionEvent_PointerCoords,
) -> Unit {
  m_motion_event_pointer_coords__clear.invoke_void_0(self.0)
}

///|
let m_motion_event_pointer_coords__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"copyFrom", b"(Landroid/view/MotionEvent$PointerCoords;)V",
  false,
)

///|
/// Copies the contents of another pointer coords object.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#copyFrom(android.view.MotionEvent.PointerCoords)>
pub fn[T : IsMotionEvent_PointerCoords] MotionEvent_PointerCoords::copy_from(
  self : MotionEvent_PointerCoords,
  other : T,
) -> Unit {
  m_motion_event_pointer_coords__copy_from.invoke_void_obj(
    self.0,
    other.as_motion_event_pointer_coords().as_jobject(),
  )
}

///|
let m_motion_event_pointer_coords__get_axis_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"getAxisValue", b"(I)F", false,
)

///|
/// Gets the value associated with the specified axis.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#getAxisValue(int)>
pub fn MotionEvent_PointerCoords::get_axis_value(
  self : MotionEvent_PointerCoords,
  axis : Int32,
) -> Float {
  let value = m_motion_event_pointer_coords__get_axis_value.invoke_f32_i32(
    self.0,
    axis,
  )
  value
}

///|
let m_motion_event_pointer_coords__is_resampled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"isResampled", b"()Z", false,
)

///|
/// Returns true if these pointer coordinates were generated by resampling, rather than from an actual input event from the device at this time.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#isResampled()>
pub fn MotionEvent_PointerCoords::is_resampled(
  self : MotionEvent_PointerCoords,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_motion_event_pointer_coords__is_resampled.invoke_bool_0(self.0)
  value
}

///|
pub fn MotionEvent_PointerCoords::is_resampled_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_motion_event_pointer_coords__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"<init>", b"()V", false,
)

///|
/// Creates a pointer coords object with all axes initialized to zero.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#PointerCoords()>
pub fn MotionEvent_PointerCoords::new() -> MotionEvent_PointerCoords {
  let made = m_motion_event_pointer_coords__new.invoke_new_0()
  match made {
    Some(obj) => MotionEvent_PointerCoords::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MotionEvent_PointerCoords::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_motion_event_pointer_coords__new_pointer_coords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"<init>", b"(Landroid/view/MotionEvent$PointerCoords;)V",
  false,
)

///|
/// Creates a pointer coords object as a copy of the contents of another pointer coords object.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#PointerCoords(android.view.MotionEvent.PointerCoords)>
pub fn[T : IsMotionEvent_PointerCoords] MotionEvent_PointerCoords::new_pointer_coords(
  other : T,
) -> MotionEvent_PointerCoords {
  let made = m_motion_event_pointer_coords__new_pointer_coords.invoke_new_obj(
    other.as_motion_event_pointer_coords().as_jobject(),
  )
  match made {
    Some(obj) => MotionEvent_PointerCoords::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MotionEvent_PointerCoords::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_motion_event_pointer_coords__set_axis_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent$PointerCoords", b"setAxisValue", b"(IF)V", false,
)

///|
/// Sets the value associated with the specified axis.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent.PointerCoords#setAxisValue(int,%20float)>
pub fn MotionEvent_PointerCoords::set_axis_value(
  self : MotionEvent_PointerCoords,
  axis : Int32,
  value : Float,
) -> Unit {
  m_motion_event_pointer_coords__set_axis_value.invoke_void_i32_f32(
    self.0,
    axis,
    value,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MotionEvent_PointerCoords::cast(
  obj : T,
) -> MotionEvent_PointerCoords? {
  @JniRuntime.cast(obj.as_jobject())
}
