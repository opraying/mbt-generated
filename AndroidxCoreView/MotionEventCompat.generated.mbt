///|
/// Helper for accessing features in `MotionEvent`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat>
/// java: androidx.core.view.MotionEventCompat
pub struct MotionEventCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionEventCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionEventCompat with fn from_jobject(obj) {
  MotionEventCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionEventCompat with fn static_class_name() {
  Some(b"androidx/core/view/MotionEventCompat")
}

///|
pub impl Eq for MotionEventCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionEventCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionEventCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionEventCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionEventCompat with Eq::{equal, not_equal}

///|
pub extend MotionEventCompat with Hash::{hash_combine, hash}

///|
pub extend MotionEventCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionEventCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MotionEventCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MotionEventCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionEventCompat {
  fn as_motion_event_compat(Self) -> MotionEventCompat
}

///|
pub impl IsMotionEventCompat for MotionEventCompat with fn as_motion_event_compat(
  self,
) {
  self
}

///|
pub extend MotionEventCompat with IsMotionEventCompat::{as_motion_event_compat}

///|
pub impl @JavaLang.IsObject for MotionEventCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MotionEventCompat with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_HOVER_ENTER>
pub const MotionEventCompat_ACTION_HOVER_ENTER : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_HOVER_EXIT>
pub const MotionEventCompat_ACTION_HOVER_EXIT : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_HOVER_MOVE>
pub const MotionEventCompat_ACTION_HOVER_MOVE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_MASK>
pub const MotionEventCompat_ACTION_MASK : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_POINTER_DOWN>
pub const MotionEventCompat_ACTION_POINTER_DOWN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_POINTER_INDEX_MASK>
pub const MotionEventCompat_ACTION_POINTER_INDEX_MASK : Int32 = 65280

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_POINTER_INDEX_SHIFT>
pub const MotionEventCompat_ACTION_POINTER_INDEX_SHIFT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_POINTER_UP>
pub const MotionEventCompat_ACTION_POINTER_UP : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#ACTION_SCROLL>
pub const MotionEventCompat_ACTION_SCROLL : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_BRAKE>
pub const MotionEventCompat_AXIS_BRAKE : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_DISTANCE>
pub const MotionEventCompat_AXIS_DISTANCE : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GAS>
pub const MotionEventCompat_AXIS_GAS : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_1>
pub const MotionEventCompat_AXIS_GENERIC_1 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_10>
pub const MotionEventCompat_AXIS_GENERIC_10 : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_11>
pub const MotionEventCompat_AXIS_GENERIC_11 : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_12>
pub const MotionEventCompat_AXIS_GENERIC_12 : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_13>
pub const MotionEventCompat_AXIS_GENERIC_13 : Int32 = 44

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_14>
pub const MotionEventCompat_AXIS_GENERIC_14 : Int32 = 45

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_15>
pub const MotionEventCompat_AXIS_GENERIC_15 : Int32 = 46

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_16>
pub const MotionEventCompat_AXIS_GENERIC_16 : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_2>
pub const MotionEventCompat_AXIS_GENERIC_2 : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_3>
pub const MotionEventCompat_AXIS_GENERIC_3 : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_4>
pub const MotionEventCompat_AXIS_GENERIC_4 : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_5>
pub const MotionEventCompat_AXIS_GENERIC_5 : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_6>
pub const MotionEventCompat_AXIS_GENERIC_6 : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_7>
pub const MotionEventCompat_AXIS_GENERIC_7 : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_8>
pub const MotionEventCompat_AXIS_GENERIC_8 : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_GENERIC_9>
pub const MotionEventCompat_AXIS_GENERIC_9 : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_HAT_X>
pub const MotionEventCompat_AXIS_HAT_X : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_HAT_Y>
pub const MotionEventCompat_AXIS_HAT_Y : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_HSCROLL>
pub const MotionEventCompat_AXIS_HSCROLL : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_LTRIGGER>
pub const MotionEventCompat_AXIS_LTRIGGER : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_ORIENTATION>
pub const MotionEventCompat_AXIS_ORIENTATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_PRESSURE>
pub const MotionEventCompat_AXIS_PRESSURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RELATIVE_X>
pub const MotionEventCompat_AXIS_RELATIVE_X : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RELATIVE_Y>
pub const MotionEventCompat_AXIS_RELATIVE_Y : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RTRIGGER>
pub const MotionEventCompat_AXIS_RTRIGGER : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RUDDER>
pub const MotionEventCompat_AXIS_RUDDER : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RX>
pub const MotionEventCompat_AXIS_RX : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RY>
pub const MotionEventCompat_AXIS_RY : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_RZ>
pub const MotionEventCompat_AXIS_RZ : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_SCROLL>
pub const MotionEventCompat_AXIS_SCROLL : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_SIZE>
pub const MotionEventCompat_AXIS_SIZE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_THROTTLE>
pub const MotionEventCompat_AXIS_THROTTLE : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_TILT>
pub const MotionEventCompat_AXIS_TILT : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_TOOL_MAJOR>
pub const MotionEventCompat_AXIS_TOOL_MAJOR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_TOOL_MINOR>
pub const MotionEventCompat_AXIS_TOOL_MINOR : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_TOUCH_MAJOR>
pub const MotionEventCompat_AXIS_TOUCH_MAJOR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_TOUCH_MINOR>
pub const MotionEventCompat_AXIS_TOUCH_MINOR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_VSCROLL>
pub const MotionEventCompat_AXIS_VSCROLL : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_WHEEL>
pub const MotionEventCompat_AXIS_WHEEL : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_X>
pub const MotionEventCompat_AXIS_X : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_Y>
pub const MotionEventCompat_AXIS_Y : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#AXIS_Z>
pub const MotionEventCompat_AXIS_Z : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#BUTTON_PRIMARY>
pub const MotionEventCompat_BUTTON_PRIMARY : Int32 = 1

///|
let m_motion_event_compat__find_pointer_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"findPointerIndex", b"(Landroid/view/MotionEvent;I)I",
  true,
)

///|
/// Call `MotionEvent#findPointerIndex(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#findPointerIndex(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::find_pointer_index(
  event : T,
  pointer_id : Int32,
) -> Int32 {
  let args = m_motion_event_compat__find_pointer_index.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_id)
  let value = m_motion_event_compat__find_pointer_index.invoke_static_i32(args)
  m_motion_event_compat__find_pointer_index.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__get_action_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getActionIndex", b"(Landroid/view/MotionEvent;)I",
  true,
)

///|
/// Call `MotionEvent#getAction`, returning only the pointer index portion.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getActionIndex(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_action_index(
  event : T,
) -> Int32 {
  let value = m_motion_event_compat__get_action_index.invoke_static_i32_obj(
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_motion_event_compat__get_action_masked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getActionMasked", b"(Landroid/view/MotionEvent;)I",
  true,
)

///|
/// Call `MotionEvent#getAction`, returning only the `#ACTION_MASK` portion.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getActionMasked(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_action_masked(
  event : T,
) -> Int32 {
  let value = m_motion_event_compat__get_action_masked.invoke_static_i32_obj(
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_motion_event_compat__get_axis_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getAxisValue", b"(Landroid/view/MotionEvent;I)F",
  true,
)

///|
/// Get axis value for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getAxisValue(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_axis_value(
  event : T,
  axis : Int32,
) -> Float {
  let args = m_motion_event_compat__get_axis_value.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  let value = m_motion_event_compat__get_axis_value.invoke_static_f32(args)
  m_motion_event_compat__get_axis_value.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__get_axis_value_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getAxisValue", b"(Landroid/view/MotionEvent;II)F",
  true,
)

///|
/// Returns the value of the requested axis for the given pointer index (use `#getPointerId(MotionEvent, int)` to find the pointer identifier for this index).
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getAxisValue(android.view.MotionEvent,%20int,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_axis_value_int(
  event : T,
  axis : Int32,
  pointer_index : Int32,
) -> Float {
  let args = m_motion_event_compat__get_axis_value_int.borrow_args(3)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, axis)
  args.set_i32(2, pointer_index)
  let value = m_motion_event_compat__get_axis_value_int.invoke_static_f32(args)
  m_motion_event_compat__get_axis_value_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__get_button_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getButtonState", b"(Landroid/view/MotionEvent;)I",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getButtonState(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_button_state(
  event : T,
) -> Int32 {
  let value = m_motion_event_compat__get_button_state.invoke_static_i32_obj(
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_motion_event_compat__get_pointer_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getPointerCount", b"(Landroid/view/MotionEvent;)I",
  true,
)

///|
/// The number of pointers of data contained in this event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getPointerCount(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_pointer_count(
  event : T,
) -> Int32 {
  let value = m_motion_event_compat__get_pointer_count.invoke_static_i32_obj(
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_motion_event_compat__get_pointer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getPointerId", b"(Landroid/view/MotionEvent;I)I",
  true,
)

///|
/// Call `MotionEvent#getPointerId(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getPointerId(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_pointer_id(
  event : T,
  pointer_index : Int32,
) -> Int32 {
  let args = m_motion_event_compat__get_pointer_id.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_motion_event_compat__get_pointer_id.invoke_static_i32(args)
  m_motion_event_compat__get_pointer_id.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__get_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getSource", b"(Landroid/view/MotionEvent;)I",
  true,
)

///|
/// Gets the source of the event.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getSource(android.view.MotionEvent)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_source(
  event : T,
) -> Int32 {
  let value = m_motion_event_compat__get_source.invoke_static_i32_obj(
    event.as_motion_event().as_jobject(),
  )
  value
}

///|
let m_motion_event_compat__get_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getX", b"(Landroid/view/MotionEvent;I)F",
  true,
)

///|
/// Call `MotionEvent#getX(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getX(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_x(
  event : T,
  pointer_index : Int32,
) -> Float {
  let args = m_motion_event_compat__get_x.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_motion_event_compat__get_x.invoke_static_f32(args)
  m_motion_event_compat__get_x.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__get_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"getY", b"(Landroid/view/MotionEvent;I)F",
  true,
)

///|
/// Call `MotionEvent#getY(int)`.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#getY(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::get_y(
  event : T,
  pointer_index : Int32,
) -> Float {
  let args = m_motion_event_compat__get_y.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pointer_index)
  let value = m_motion_event_compat__get_y.invoke_static_f32(args)
  m_motion_event_compat__get_y.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_motion_event_compat__is_from_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/view/MotionEventCompat", b"isFromSource", b"(Landroid/view/MotionEvent;I)Z",
  true,
)

///|
/// Determines whether the event is from the given source.
/// Docs: <https://developer.android.com/reference/androidx/core/view/MotionEventCompat#isFromSource(android.view.MotionEvent,%20int)>
pub fn[T : @AndroidView.IsMotionEvent] MotionEventCompat::is_from_source(
  event : T,
  source : Int32,
) -> Bool {
  let args = m_motion_event_compat__is_from_source.borrow_args(2)
  let held0 = event.as_motion_event().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, source)
  let value = m_motion_event_compat__is_from_source.invoke_static_bool(args)
  m_motion_event_compat__is_from_source.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MotionEventCompat::cast(
  obj : T,
) -> MotionEventCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
