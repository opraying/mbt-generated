///|
/// Helper for tracking the velocity of motion events, for implementing flinging and other such gestures.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker>
/// java: android.view.VelocityTracker
pub struct VelocityTracker(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VelocityTracker with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VelocityTracker with fn from_jobject(obj) {
  VelocityTracker(obj)
}

///|
pub impl @JniRuntime.JavaObject for VelocityTracker with fn static_class_name() {
  Some(b"android/view/VelocityTracker")
}

///|
pub impl Eq for VelocityTracker with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VelocityTracker with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VelocityTracker with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VelocityTracker with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VelocityTracker with Eq::{equal, not_equal}

///|
pub extend VelocityTracker with Hash::{hash_combine, hash}

///|
pub extend VelocityTracker with Show::{output, to_string}

///|
pub impl @debug.Debug for VelocityTracker with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VelocityTracker",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VelocityTracker with @debug.Debug::{to_repr}

///|
pub(open) trait IsVelocityTracker {
  fn as_velocity_tracker(Self) -> VelocityTracker
}

///|
pub impl IsVelocityTracker for VelocityTracker with fn as_velocity_tracker(self) {
  self
}

///|
pub extend VelocityTracker with IsVelocityTracker::{as_velocity_tracker}

///|
pub impl @JavaLang.IsObject for VelocityTracker with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VelocityTracker with @JavaLang.IsObject::{as_object}

///|
let m_velocity_tracker__add_movement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"addMovement", b"(Landroid/view/MotionEvent;)V",
  false,
)

///|
/// Add a user's movement to the tracker.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#addMovement(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] VelocityTracker::add_movement(
  self : VelocityTracker,
  event : T,
) -> Unit {
  m_velocity_tracker__add_movement.invoke_void_obj(
    self.0,
    event.as_motion_event().as_jobject(),
  )
}

///|
let m_velocity_tracker__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"clear", b"()V", false,
)

///|
/// Reset the velocity tracker back to its initial state.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#clear()>
pub fn VelocityTracker::clear(self : VelocityTracker) -> Unit {
  m_velocity_tracker__clear.invoke_void_0(self.0)
}

///|
let m_velocity_tracker__compute_current_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"computeCurrentVelocity", b"(I)V", false,
)

///|
/// Equivalent to invoking `#computeCurrentVelocity(int, float)` with a maximum velocity of Float.MAX_VALUE.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#computeCurrentVelocity(int)>
pub fn VelocityTracker::compute_current_velocity(
  self : VelocityTracker,
  units : Int32,
) -> Unit {
  m_velocity_tracker__compute_current_velocity.invoke_void_i32(self.0, units)
}

///|
let m_velocity_tracker__compute_current_velocity_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"computeCurrentVelocity", b"(IF)V", false,
)

///|
/// Compute the current velocity based on the points that have been collected.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#computeCurrentVelocity(int,%20float)>
pub fn VelocityTracker::compute_current_velocity_float(
  self : VelocityTracker,
  units : Int32,
  max_velocity : Float,
) -> Unit {
  m_velocity_tracker__compute_current_velocity_float.invoke_void_i32_f32(
    self.0,
    units,
    max_velocity,
  )
}

///|
let m_velocity_tracker__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#finalize()>
pub fn VelocityTracker::finalize(
  self : VelocityTracker,
) -> Unit raise @JniRuntime.JniError {
  m_velocity_tracker__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_velocity_tracker__get_axis_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getAxisVelocity", b"(I)F", false,
)

///|
/// Equivalent to calling `#getAxisVelocity(int, int)` for `axis` and the active pointer.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getAxisVelocity(int)>
pub fn VelocityTracker::get_axis_velocity(
  self : VelocityTracker,
  axis : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_velocity_tracker__get_axis_velocity.invoke_f32_i32(self.0, axis)
  value
}

///|
pub fn VelocityTracker::get_axis_velocity_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_velocity_tracker__get_axis_velocity_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getAxisVelocity", b"(II)F", false,
)

///|
/// Retrieve the last computed velocity for a given motion axis.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getAxisVelocity(int,%20int)>
pub fn VelocityTracker::get_axis_velocity_int(
  self : VelocityTracker,
  axis : Int32,
  id : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_velocity_tracker__get_axis_velocity_int.borrow_args(2)
  args.set_i32(0, axis)
  args.set_i32(1, id)
  let value = m_velocity_tracker__get_axis_velocity_int.invoke_f32(self.0, args)
  m_velocity_tracker__get_axis_velocity_int.release_args()
  value
}

///|
pub fn VelocityTracker::get_axis_velocity_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_velocity_tracker__get_x_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getXVelocity", b"(I)F", false,
)

///|
/// Retrieve the last computed X velocity.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getXVelocity(int)>
pub fn VelocityTracker::get_x_velocity(
  self : VelocityTracker,
  id : Int32,
) -> Float {
  let value = m_velocity_tracker__get_x_velocity.invoke_f32_i32(self.0, id)
  value
}

///|
let m_velocity_tracker__get_y_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getYVelocity", b"(I)F", false,
)

///|
/// Retrieve the last computed Y velocity.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getYVelocity(int)>
pub fn VelocityTracker::get_y_velocity(
  self : VelocityTracker,
  id : Int32,
) -> Float {
  let value = m_velocity_tracker__get_y_velocity.invoke_f32_i32(self.0, id)
  value
}

///|
let m_velocity_tracker__is_axis_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"isAxisSupported", b"(I)Z", false,
)

///|
/// Checks whether a given velocity-trackable `MotionEvent` axis is supported for velocity tracking by this `VelocityTracker` instance (refer to `#getAxisVelocity(int, int)` for a list
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#isAxisSupported(int)>
pub fn VelocityTracker::is_axis_supported(
  self : VelocityTracker,
  axis : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_velocity_tracker__is_axis_supported.invoke_bool_i32(
    self.0,
    axis,
  )
  value
}

///|
pub fn VelocityTracker::is_axis_supported_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_velocity_tracker__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"obtain", b"()Landroid/view/VelocityTracker;",
  true,
)

///|
/// Retrieve a new VelocityTracker object to watch the velocity of a motion.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#obtain()>
pub fn VelocityTracker::obtain() -> VelocityTracker? {
  let value = m_velocity_tracker__obtain.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(VelocityTracker::from_jobject(obj))
  }
}

///|
let m_velocity_tracker__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"recycle", b"()V", false,
)

///|
/// Return a VelocityTracker object back to be re-used by others.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#recycle()>
pub fn VelocityTracker::recycle(self : VelocityTracker) -> Unit {
  m_velocity_tracker__recycle.invoke_void_0(self.0)
}

///|
let m_velocity_tracker__x_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getXVelocity", b"()F", false,
)

///|
/// Retrieve the last computed X velocity.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getXVelocity()>
pub fn VelocityTracker::x_velocity(self : VelocityTracker) -> Float {
  let value = m_velocity_tracker__x_velocity.invoke_f32_0(self.0)
  value
}

///|
let m_velocity_tracker__y_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VelocityTracker", b"getYVelocity", b"()F", false,
)

///|
/// Retrieve the last computed Y velocity.
/// Docs: <https://developer.android.com/reference/android/view/VelocityTracker#getYVelocity()>
pub fn VelocityTracker::y_velocity(self : VelocityTracker) -> Float {
  let value = m_velocity_tracker__y_velocity.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] VelocityTracker::cast(
  obj : T,
) -> VelocityTracker? {
  @JniRuntime.cast(obj.as_jobject())
}
