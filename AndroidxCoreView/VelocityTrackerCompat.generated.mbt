///|
/// Helper for accessing features in `VelocityTracker`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat>
/// java: androidx.core.view.VelocityTrackerCompat
pub struct VelocityTrackerCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat with fn from_jobject(
  obj,
) {
  VelocityTrackerCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for VelocityTrackerCompat with fn static_class_name() {
  Some(b"androidx/core/view/VelocityTrackerCompat")
}

///|
pub impl Eq for VelocityTrackerCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VelocityTrackerCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VelocityTrackerCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VelocityTrackerCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VelocityTrackerCompat with Eq::{equal, not_equal}

///|
pub extend VelocityTrackerCompat with Hash::{hash_combine, hash}

///|
pub extend VelocityTrackerCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for VelocityTrackerCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VelocityTrackerCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VelocityTrackerCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsVelocityTrackerCompat {
  fn as_velocity_tracker_compat(Self) -> VelocityTrackerCompat
}

///|
pub impl IsVelocityTrackerCompat for VelocityTrackerCompat with fn as_velocity_tracker_compat(
  self,
) {
  self
}

///|
pub extend VelocityTrackerCompat with IsVelocityTrackerCompat::{
  as_velocity_tracker_compat,
}

///|
pub impl @JavaLang.IsObject for VelocityTrackerCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VelocityTrackerCompat with @JavaLang.IsObject::{as_object}

///|
let m_velocity_tracker_compat__add_movement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"addMovement", b"(Landroid/view/VelocityTracker;Landroid/view/MotionEvent;)V",
  true,
)

///|
/// Add a user's movement to the tracker.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#addMovement(android.view.VelocityTracker,%20android.view.MotionEvent)>
pub fn[T0 : @AndroidView.IsVelocityTracker, T1 : @AndroidView.IsMotionEvent] VelocityTrackerCompat::add_movement(
  tracker : T0,
  event : T1,
) -> Unit {
  let args = m_velocity_tracker_compat__add_movement.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  let held1 = event.as_motion_event().as_jobject()
  args.set_obj(1, held1)
  m_velocity_tracker_compat__add_movement.invoke_static_void(args)
  m_velocity_tracker_compat__add_movement.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_velocity_tracker_compat__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"clear", b"(Landroid/view/VelocityTracker;)V",
  true,
)

///|
/// Reset the velocity tracker back to its initial state.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#clear(android.view.VelocityTracker)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::clear(
  tracker : T,
) -> Unit {
  m_velocity_tracker_compat__clear.invoke_static_void_obj(
    tracker.as_velocity_tracker().as_jobject(),
  )
}

///|
let m_velocity_tracker_compat__compute_current_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"computeCurrentVelocity", b"(Landroid/view/VelocityTracker;I)V",
  true,
)

///|
/// Equivalent to invoking `#computeCurrentVelocity(VelocityTracker, int, float)` with a maximum velocity of Float.MAX_VALUE.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#computeCurrentVelocity(android.view.VelocityTracker,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::compute_current_velocity(
  tracker : T,
  units : Int32,
) -> Unit {
  let args = m_velocity_tracker_compat__compute_current_velocity.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, units)
  m_velocity_tracker_compat__compute_current_velocity.invoke_static_void(args)
  m_velocity_tracker_compat__compute_current_velocity.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_velocity_tracker_compat__compute_current_velocity_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"computeCurrentVelocity", b"(Landroid/view/VelocityTracker;IF)V",
  true,
)

///|
/// Compute the current velocity based on the points that have been collected.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#computeCurrentVelocity(android.view.VelocityTracker,%20int,%20float)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::compute_current_velocity_float(
  tracker : T,
  units : Int32,
  max_velocity : Float,
) -> Unit {
  let args = m_velocity_tracker_compat__compute_current_velocity_float.borrow_args(
    3,
  )
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, units)
  args.set_f32(2, max_velocity)
  m_velocity_tracker_compat__compute_current_velocity_float.invoke_static_void(
    args,
  )
  m_velocity_tracker_compat__compute_current_velocity_float.release_args()
  @JniRuntime.keepalive(held0)
}

///|
let m_velocity_tracker_compat__get_axis_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"getAxisVelocity", b"(Landroid/view/VelocityTracker;I)F",
  true,
)

///|
/// Equivalent to calling `#getAxisVelocity(VelocityTracker, int, int)` for `axis` and the active pointer.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#getAxisVelocity(android.view.VelocityTracker,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::get_axis_velocity(
  tracker : T,
  axis : Int32,
) -> Float {
  let args = m_velocity_tracker_compat__get_axis_velocity.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  let value = m_velocity_tracker_compat__get_axis_velocity.invoke_static_f32(
    args,
  )
  m_velocity_tracker_compat__get_axis_velocity.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_velocity_tracker_compat__get_axis_velocity_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"getAxisVelocity", b"(Landroid/view/VelocityTracker;II)F",
  true,
)

///|
/// Retrieve the last computed velocity for a given motion axis.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#getAxisVelocity(android.view.VelocityTracker,%20int,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::get_axis_velocity_int(
  tracker : T,
  axis : Int32,
  pointer_id : Int32,
) -> Float {
  let args = m_velocity_tracker_compat__get_axis_velocity_int.borrow_args(3)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  args.set_i32(2, pointer_id)
  let value = m_velocity_tracker_compat__get_axis_velocity_int.invoke_static_f32(
    args,
  )
  m_velocity_tracker_compat__get_axis_velocity_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_velocity_tracker_compat__get_x_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"getXVelocity", b"(Landroid/view/VelocityTracker;I)F",
  true,
)

///|
/// Call `VelocityTracker#getXVelocity(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#getXVelocity(android.view.VelocityTracker,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::get_x_velocity(
  tracker : T,
  pointer_id : Int32,
) -> Float {
  let args = m_velocity_tracker_compat__get_x_velocity.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_id)
  let value = m_velocity_tracker_compat__get_x_velocity.invoke_static_f32(args)
  m_velocity_tracker_compat__get_x_velocity.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_velocity_tracker_compat__get_y_velocity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"getYVelocity", b"(Landroid/view/VelocityTracker;I)F",
  true,
)

///|
/// Call `VelocityTracker#getYVelocity(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#getYVelocity(android.view.VelocityTracker,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::get_y_velocity(
  tracker : T,
  pointer_id : Int32,
) -> Float {
  let args = m_velocity_tracker_compat__get_y_velocity.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_id)
  let value = m_velocity_tracker_compat__get_y_velocity.invoke_static_f32(args)
  m_velocity_tracker_compat__get_y_velocity.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_velocity_tracker_compat__is_axis_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"isAxisSupported", b"(Landroid/view/VelocityTracker;I)Z",
  true,
)

///|
/// Checks whether a given velocity-trackable `MotionEvent` axis is supported for velocity tracking by this `VelocityTracker` instance (refer to `#getAxisVelocity(VelocityTracker, int, int)`
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#isAxisSupported(android.view.VelocityTracker,%20int)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::is_axis_supported(
  tracker : T,
  axis : Int32,
) -> Bool {
  let args = m_velocity_tracker_compat__is_axis_supported.borrow_args(2)
  let held0 = tracker.as_velocity_tracker().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  let value = m_velocity_tracker_compat__is_axis_supported.invoke_static_bool(
    args,
  )
  m_velocity_tracker_compat__is_axis_supported.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_velocity_tracker_compat__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/VelocityTrackerCompat", b"recycle", b"(Landroid/view/VelocityTracker;)V",
  true,
)

///|
/// Return a `VelocityTracker` object back to be re-used by others.
/// Docs: <https://developer.android.com/reference/androidx/core/view/VelocityTrackerCompat#recycle(android.view.VelocityTracker)>
pub fn[T : @AndroidView.IsVelocityTracker] VelocityTrackerCompat::recycle(
  tracker : T,
) -> Unit {
  m_velocity_tracker_compat__recycle.invoke_static_void_obj(
    tracker.as_velocity_tracker().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] VelocityTrackerCompat::cast(
  obj : T,
) -> VelocityTrackerCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
