///|
/// Object used to report movement (mouse, pen, finger, trackball) events.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent>
/// java: android.view.MotionEvent
pub struct MotionEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MotionEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent with fn from_jobject(obj) {
  MotionEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for MotionEvent with fn static_class_name() {
  Some(b"android/view/MotionEvent")
}

///|
pub impl Eq for MotionEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MotionEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MotionEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MotionEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MotionEvent with Eq::{equal, not_equal}

///|
pub extend MotionEvent with Hash::{hash_combine, hash}

///|
pub extend MotionEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for MotionEvent with fn to_repr(self) {
  @debug.Repr::opaque_("MotionEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MotionEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsMotionEvent {
  fn as_motion_event(Self) -> MotionEvent
}

///|
pub impl IsMotionEvent for MotionEvent with fn as_motion_event(self) {
  self
}

///|
pub extend MotionEvent with IsMotionEvent::{as_motion_event}

///|
pub impl @AndroidOs.IsParcelable for MotionEvent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MotionEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsInputEvent for MotionEvent with fn as_input_event(self) {
  InputEvent::from_jobject(self.0)
}

///|
pub extend MotionEvent with IsInputEvent::{as_input_event}

///|
pub impl @JavaLang.IsObject for MotionEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MotionEvent with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_BUTTON_PRESS>
pub const MotionEvent_ACTION_BUTTON_PRESS : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_BUTTON_RELEASE>
pub const MotionEvent_ACTION_BUTTON_RELEASE : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_CANCEL>
pub const MotionEvent_ACTION_CANCEL : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_DOWN>
pub const MotionEvent_ACTION_DOWN : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_HOVER_ENTER>
pub const MotionEvent_ACTION_HOVER_ENTER : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_HOVER_EXIT>
pub const MotionEvent_ACTION_HOVER_EXIT : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_HOVER_MOVE>
pub const MotionEvent_ACTION_HOVER_MOVE : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_MASK>
pub const MotionEvent_ACTION_MASK : Int32 = 255

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_MOVE>
pub const MotionEvent_ACTION_MOVE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_OUTSIDE>
pub const MotionEvent_ACTION_OUTSIDE : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_1_DOWN>
pub const MotionEvent_ACTION_POINTER_1_DOWN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_1_UP>
pub const MotionEvent_ACTION_POINTER_1_UP : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_2_DOWN>
pub const MotionEvent_ACTION_POINTER_2_DOWN : Int32 = 261

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_2_UP>
pub const MotionEvent_ACTION_POINTER_2_UP : Int32 = 262

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_3_DOWN>
pub const MotionEvent_ACTION_POINTER_3_DOWN : Int32 = 517

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_3_UP>
pub const MotionEvent_ACTION_POINTER_3_UP : Int32 = 518

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_DOWN>
pub const MotionEvent_ACTION_POINTER_DOWN : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_ID_MASK>
pub const MotionEvent_ACTION_POINTER_ID_MASK : Int32 = 65280

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_ID_SHIFT>
pub const MotionEvent_ACTION_POINTER_ID_SHIFT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_INDEX_MASK>
pub const MotionEvent_ACTION_POINTER_INDEX_MASK : Int32 = 65280

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_INDEX_SHIFT>
pub const MotionEvent_ACTION_POINTER_INDEX_SHIFT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_POINTER_UP>
pub const MotionEvent_ACTION_POINTER_UP : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_SCROLL>
pub const MotionEvent_ACTION_SCROLL : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#ACTION_UP>
pub const MotionEvent_ACTION_UP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_BRAKE>
pub const MotionEvent_AXIS_BRAKE : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_DISTANCE>
pub const MotionEvent_AXIS_DISTANCE : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GAS>
pub const MotionEvent_AXIS_GAS : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_1>
pub const MotionEvent_AXIS_GENERIC_1 : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_10>
pub const MotionEvent_AXIS_GENERIC_10 : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_11>
pub const MotionEvent_AXIS_GENERIC_11 : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_12>
pub const MotionEvent_AXIS_GENERIC_12 : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_13>
pub const MotionEvent_AXIS_GENERIC_13 : Int32 = 44

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_14>
pub const MotionEvent_AXIS_GENERIC_14 : Int32 = 45

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_15>
pub const MotionEvent_AXIS_GENERIC_15 : Int32 = 46

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_16>
pub const MotionEvent_AXIS_GENERIC_16 : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_2>
pub const MotionEvent_AXIS_GENERIC_2 : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_3>
pub const MotionEvent_AXIS_GENERIC_3 : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_4>
pub const MotionEvent_AXIS_GENERIC_4 : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_5>
pub const MotionEvent_AXIS_GENERIC_5 : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_6>
pub const MotionEvent_AXIS_GENERIC_6 : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_7>
pub const MotionEvent_AXIS_GENERIC_7 : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_8>
pub const MotionEvent_AXIS_GENERIC_8 : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GENERIC_9>
pub const MotionEvent_AXIS_GENERIC_9 : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GESTURE_PINCH_SCALE_FACTOR>
pub const MotionEvent_AXIS_GESTURE_PINCH_SCALE_FACTOR : Int32 = 52

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GESTURE_SCROLL_X_DISTANCE>
pub const MotionEvent_AXIS_GESTURE_SCROLL_X_DISTANCE : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GESTURE_SCROLL_Y_DISTANCE>
pub const MotionEvent_AXIS_GESTURE_SCROLL_Y_DISTANCE : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GESTURE_X_OFFSET>
pub const MotionEvent_AXIS_GESTURE_X_OFFSET : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_GESTURE_Y_OFFSET>
pub const MotionEvent_AXIS_GESTURE_Y_OFFSET : Int32 = 49

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_HAT_X>
pub const MotionEvent_AXIS_HAT_X : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_HAT_Y>
pub const MotionEvent_AXIS_HAT_Y : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_HSCROLL>
pub const MotionEvent_AXIS_HSCROLL : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_LTRIGGER>
pub const MotionEvent_AXIS_LTRIGGER : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_ORIENTATION>
pub const MotionEvent_AXIS_ORIENTATION : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_PRESSURE>
pub const MotionEvent_AXIS_PRESSURE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RELATIVE_X>
pub const MotionEvent_AXIS_RELATIVE_X : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RELATIVE_Y>
pub const MotionEvent_AXIS_RELATIVE_Y : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RTRIGGER>
pub const MotionEvent_AXIS_RTRIGGER : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RUDDER>
pub const MotionEvent_AXIS_RUDDER : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RX>
pub const MotionEvent_AXIS_RX : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RY>
pub const MotionEvent_AXIS_RY : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_RZ>
pub const MotionEvent_AXIS_RZ : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_SCROLL>
pub const MotionEvent_AXIS_SCROLL : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_SIZE>
pub const MotionEvent_AXIS_SIZE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_THROTTLE>
pub const MotionEvent_AXIS_THROTTLE : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_TILT>
pub const MotionEvent_AXIS_TILT : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_TOOL_MAJOR>
pub const MotionEvent_AXIS_TOOL_MAJOR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_TOOL_MINOR>
pub const MotionEvent_AXIS_TOOL_MINOR : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_TOUCH_MAJOR>
pub const MotionEvent_AXIS_TOUCH_MAJOR : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_TOUCH_MINOR>
pub const MotionEvent_AXIS_TOUCH_MINOR : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_VSCROLL>
pub const MotionEvent_AXIS_VSCROLL : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_WHEEL>
pub const MotionEvent_AXIS_WHEEL : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_X>
pub const MotionEvent_AXIS_X : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_Y>
pub const MotionEvent_AXIS_Y : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#AXIS_Z>
pub const MotionEvent_AXIS_Z : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_BACK>
pub const MotionEvent_BUTTON_BACK : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_FORWARD>
pub const MotionEvent_BUTTON_FORWARD : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_PRIMARY>
pub const MotionEvent_BUTTON_PRIMARY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_SECONDARY>
pub const MotionEvent_BUTTON_SECONDARY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_STYLUS_PRIMARY>
pub const MotionEvent_BUTTON_STYLUS_PRIMARY : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_STYLUS_SECONDARY>
pub const MotionEvent_BUTTON_STYLUS_SECONDARY : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#BUTTON_TERTIARY>
pub const MotionEvent_BUTTON_TERTIARY : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CLASSIFICATION_AMBIGUOUS_GESTURE>
pub const MotionEvent_CLASSIFICATION_AMBIGUOUS_GESTURE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CLASSIFICATION_DEEP_PRESS>
pub const MotionEvent_CLASSIFICATION_DEEP_PRESS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CLASSIFICATION_NONE>
pub const MotionEvent_CLASSIFICATION_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CLASSIFICATION_PINCH>
pub const MotionEvent_CLASSIFICATION_PINCH : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CLASSIFICATION_TWO_FINGER_SWIPE>
pub const MotionEvent_CLASSIFICATION_TWO_FINGER_SWIPE : Int32 = 3

///|
let f_motion_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/MotionEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/MotionEvent;>;
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#CREATOR>
pub fn MotionEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_motion_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#EDGE_BOTTOM>
pub const MotionEvent_EDGE_BOTTOM : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#EDGE_LEFT>
pub const MotionEvent_EDGE_LEFT : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#EDGE_RIGHT>
pub const MotionEvent_EDGE_RIGHT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#EDGE_TOP>
pub const MotionEvent_EDGE_TOP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#FLAG_CANCELED>
pub const MotionEvent_FLAG_CANCELED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#FLAG_WINDOW_IS_OBSCURED>
pub const MotionEvent_FLAG_WINDOW_IS_OBSCURED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#FLAG_WINDOW_IS_PARTIALLY_OBSCURED>
pub const MotionEvent_FLAG_WINDOW_IS_PARTIALLY_OBSCURED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#INVALID_POINTER_ID>
pub const MotionEvent_INVALID_POINTER_ID : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#TOOL_TYPE_ERASER>
pub const MotionEvent_TOOL_TYPE_ERASER : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#TOOL_TYPE_FINGER>
pub const MotionEvent_TOOL_TYPE_FINGER : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#TOOL_TYPE_MOUSE>
pub const MotionEvent_TOOL_TYPE_MOUSE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#TOOL_TYPE_STYLUS>
pub const MotionEvent_TOOL_TYPE_STYLUS : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#TOOL_TYPE_UNKNOWN>
pub const MotionEvent_TOOL_TYPE_UNKNOWN : Int32 = 0

///|
let m_motion_event__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getAction", b"()I", false,
)

///|
/// Return the kind of action being performed.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getAction()>
pub fn MotionEvent::action(self : MotionEvent) -> Int32 {
  let value = m_motion_event__action.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__action_button : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getActionButton", b"()I", false,
)

///|
/// Gets which button has been modified during a press or release action.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getActionButton()>
pub fn MotionEvent::action_button(self : MotionEvent) -> Int32 {
  let value = m_motion_event__action_button.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__action_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getActionIndex", b"()I", false,
)

///|
/// For `#ACTION_POINTER_DOWN` or `#ACTION_POINTER_UP` as returned by `#getActionMasked`, this returns the associated pointer index.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getActionIndex()>
pub fn MotionEvent::action_index(self : MotionEvent) -> Int32 {
  let value = m_motion_event__action_index.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__action_masked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getActionMasked", b"()I", false,
)

///|
/// Return the masked action being performed, without pointer index information.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getActionMasked()>
pub fn MotionEvent::action_masked(self : MotionEvent) -> Int32 {
  let value = m_motion_event__action_masked.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__action_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"actionToString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string that represents the symbolic name of the specified unmasked action such as "ACTION_DOWN", "ACTION_POINTER_DOWN(3)" or an equivalent numeric constant such as "35" if
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#actionToString(int)>
pub fn MotionEvent::action_to_string(action : Int32) -> String? {
  let value = m_motion_event__action_to_string.invoke_static_string_i32(action)
  value
}

///|
let m_motion_event__add_batch : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"addBatch", b"(JFFFFI)V", false,
)

///|
/// Add a new movement to the batch of movements in this event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#addBatch(long,%20float,%20float,%20float,%20float,%20int)>
pub fn MotionEvent::add_batch(
  self : MotionEvent,
  event_time : Int64,
  x : Float,
  y : Float,
  pressure : Float,
  size : Float,
  meta_state : Int32,
) -> Unit {
  let args = m_motion_event__add_batch.borrow_args(6)
  args.set_i64(0, event_time)
  args.set_f32(1, x)
  args.set_f32(2, y)
  args.set_f32(3, pressure)
  args.set_f32(4, size)
  args.set_i32(5, meta_state)
  m_motion_event__add_batch.invoke_void(self.0, args)
  m_motion_event__add_batch.release_args()
}

///|
let m_motion_event__add_batch_array_pointer_coords_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"addBatch", b"(J[Landroid/view/MotionEvent$PointerCoords;I)V",
  false,
)

///|
/// Add a new movement to the batch of movements in this event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#addBatch(long,%20android.view.MotionEvent.PointerCoords[],%20int)>
pub fn MotionEvent::add_batch_array_pointer_coords_int(
  self : MotionEvent,
  event_time : Int64,
  pointer_coords : @JniRuntime.JObjectArray[MotionEvent_PointerCoords],
  meta_state : Int32,
) -> Unit {
  let args = m_motion_event__add_batch_array_pointer_coords_int.borrow_args(3)
  args.set_i64(0, event_time)
  let held1 = pointer_coords.as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, meta_state)
  m_motion_event__add_batch_array_pointer_coords_int.invoke_void(self.0, args)
  m_motion_event__add_batch_array_pointer_coords_int.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_motion_event__axis_from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"axisFromString", b"(Ljava/lang/String;)I", true,
)

///|
/// Gets an axis by its symbolic name such as "AXIS_X" or an equivalent numeric constant such as "42".
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#axisFromString(java.lang.String)>
pub fn MotionEvent::axis_from_string(symbolic_name : String) -> Int32 {
  let args = m_motion_event__axis_from_string.borrow_args(1)
  args.set_string(0, symbolic_name)
  let value = m_motion_event__axis_from_string.invoke_static_i32(args)
  args.drop_locals()
  m_motion_event__axis_from_string.release_args()
  value
}

///|
let m_motion_event__axis_to_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"axisToString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a string that represents the symbolic name of the specified axis such as "AXIS_X" or an equivalent numeric constant such as "42" if unknown.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#axisToString(int)>
pub fn MotionEvent::axis_to_string(axis : Int32) -> String? {
  let value = m_motion_event__axis_to_string.invoke_static_string_i32(axis)
  value
}

///|
let m_motion_event__button_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getButtonState", b"()I", false,
)

///|
/// Gets the state of all buttons that are pressed such as a mouse or stylus button.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getButtonState()>
pub fn MotionEvent::button_state(self : MotionEvent) -> Int32 {
  let value = m_motion_event__button_state.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__classification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getClassification", b"()I", false,
)

///|
/// Returns the classification for the current gesture.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getClassification()>
pub fn MotionEvent::classification(
  self : MotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_motion_event__classification.invoke_i32_0(self.0)
  value
}

///|
pub fn MotionEvent::classification_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_motion_event__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getDeviceId", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getDeviceId()>
pub fn MotionEvent::device_id(self : MotionEvent) -> Int32 {
  let value = m_motion_event__device_id.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__down_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getDownTime", b"()J", false,
)

///|
/// Returns the time (in ms) when the user originally pressed down to start a stream of position events.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getDownTime()>
pub fn MotionEvent::down_time(self : MotionEvent) -> Int64 {
  let value = m_motion_event__down_time.invoke_i64_0(self.0)
  value
}

///|
let m_motion_event__edge_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getEdgeFlags", b"()I", false,
)

///|
/// Returns a bitfield indicating which edges, if any, were touched by this MotionEvent.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getEdgeFlags()>
pub fn MotionEvent::edge_flags(self : MotionEvent) -> Int32 {
  let value = m_motion_event__edge_flags.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getEventTime", b"()J", false,
)

///|
/// Retrieve the time this event occurred, in the `android.os.SystemClock#uptimeMillis` time base.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getEventTime()>
pub fn MotionEvent::event_time(self : MotionEvent) -> Int64 {
  let value = m_motion_event__event_time.invoke_i64_0(self.0)
  value
}

///|
let m_motion_event__event_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getEventTimeNanos", b"()J", false,
)

///|
/// Retrieve the time this event occurred, in the `android.os.SystemClock#uptimeMillis` time base but with nanosecond precision.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getEventTimeNanos()>
pub fn MotionEvent::event_time_nanos(
  self : MotionEvent,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_motion_event__event_time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn MotionEvent::event_time_nanos_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_event__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#finalize()>
pub fn MotionEvent::finalize(
  self : MotionEvent,
) -> Unit raise @JniRuntime.JniError {
  m_motion_event__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_motion_event__find_pointer_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"findPointerIndex", b"(I)I", false,
)

///|
/// Given a pointer identifier, find the index of its data in the event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#findPointerIndex(int)>
pub fn MotionEvent::find_pointer_index(
  self : MotionEvent,
  pointer_id : Int32,
) -> Int32 {
  let value = m_motion_event__find_pointer_index.invoke_i32_i32(
    self.0,
    pointer_id,
  )
  value
}

///|
let m_motion_event__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getFlags", b"()I", false,
)

///|
/// Gets the motion event flags.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getFlags()>
pub fn MotionEvent::flags(self : MotionEvent) -> Int32 {
  let value = m_motion_event__flags.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__get_axis_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getAxisValue", b"(I)F", false,
)

///|
/// `#getAxisValue(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getAxisValue(int)>
pub fn MotionEvent::get_axis_value(self : MotionEvent, axis : Int32) -> Float {
  let value = m_motion_event__get_axis_value.invoke_f32_i32(self.0, axis)
  value
}

///|
let m_motion_event__get_axis_value_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getAxisValue", b"(II)F", false,
)

///|
/// Returns the value of the requested axis for the given pointer index (use `#getPointerId(int)` to find the pointer identifier for this index).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getAxisValue(int,%20int)>
pub fn MotionEvent::get_axis_value_int(
  self : MotionEvent,
  axis : Int32,
  pointer_index : Int32,
) -> Float {
  let args = m_motion_event__get_axis_value_int.borrow_args(2)
  args.set_i32(0, axis)
  args.set_i32(1, pointer_index)
  let value = m_motion_event__get_axis_value_int.invoke_f32(self.0, args)
  m_motion_event__get_axis_value_int.release_args()
  value
}

///|
let m_motion_event__get_historical_axis_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalAxisValue", b"(II)F", false,
)

///|
/// `#getHistoricalAxisValue(int, int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalAxisValue(int,%20int)>
pub fn MotionEvent::get_historical_axis_value(
  self : MotionEvent,
  axis : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_axis_value.borrow_args(2)
  args.set_i32(0, axis)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_axis_value.invoke_f32(self.0, args)
  m_motion_event__get_historical_axis_value.release_args()
  value
}

///|
let m_motion_event__get_historical_axis_value_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalAxisValue", b"(III)F", false,
)

///|
/// Returns the historical value of the requested axis, as per `#getAxisValue(int, int)`, occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalAxisValue(int,%20int,%20int)>
pub fn MotionEvent::get_historical_axis_value_int(
  self : MotionEvent,
  axis : Int32,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_axis_value_int.borrow_args(3)
  args.set_i32(0, axis)
  args.set_i32(1, pointer_index)
  args.set_i32(2, pos)
  let value = m_motion_event__get_historical_axis_value_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_axis_value_int.release_args()
  value
}

///|
let m_motion_event__get_historical_event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalEventTime", b"(I)J", false,
)

///|
/// Returns the time that a historical movement occurred between this event and the previous event, in the `android.os.SystemClock#uptimeMillis` time base.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalEventTime(int)>
pub fn MotionEvent::get_historical_event_time(
  self : MotionEvent,
  pos : Int32,
) -> Int64 {
  let value = m_motion_event__get_historical_event_time.invoke_i64_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_event_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalEventTimeNanos", b"(I)J", false,
)

///|
/// Returns the time that a historical movement occurred between this event and the previous event, in the `android.os.SystemClock#uptimeMillis` time base but with nanosecond (instead of
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalEventTimeNanos(int)>
pub fn MotionEvent::get_historical_event_time_nanos(
  self : MotionEvent,
  pos : Int32,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_motion_event__get_historical_event_time_nanos.invoke_i64_i32(
    self.0,
    pos,
  )
  value
}

///|
pub fn MotionEvent::get_historical_event_time_nanos_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_event__get_historical_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalOrientation", b"(I)F", false,
)

///|
/// `#getHistoricalOrientation(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalOrientation(int)>
pub fn MotionEvent::get_historical_orientation(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_orientation.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_orientation_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalOrientation", b"(II)F", false,
)

///|
/// Returns a historical orientation coordinate, as per `#getOrientation(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalOrientation(int,%20int)>
pub fn MotionEvent::get_historical_orientation_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_orientation_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_orientation_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_orientation_int.release_args()
  value
}

///|
let m_motion_event__get_historical_pointer_coords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalPointerCoords", b"(IILandroid/view/MotionEvent$PointerCoords;)V",
  false,
)

///|
/// Populates a `PointerCoords` object with historical pointer coordinate data, as per `#getPointerCoords`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalPointerCoords(int,%20int,%20android.view.MotionEvent.PointerCoords)>
pub fn[T : IsMotionEvent_PointerCoords] MotionEvent::get_historical_pointer_coords(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
  out_pointer_coords : T,
) -> Unit {
  let args = m_motion_event__get_historical_pointer_coords.borrow_args(3)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let held2 = out_pointer_coords.as_motion_event_pointer_coords().as_jobject()
  args.set_obj(2, held2)
  m_motion_event__get_historical_pointer_coords.invoke_void(self.0, args)
  m_motion_event__get_historical_pointer_coords.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_motion_event__get_historical_pressure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalPressure", b"(I)F", false,
)

///|
/// `#getHistoricalPressure(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalPressure(int)>
pub fn MotionEvent::get_historical_pressure(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_pressure.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_pressure_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalPressure", b"(II)F", false,
)

///|
/// Returns a historical pressure coordinate, as per `#getPressure(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalPressure(int,%20int)>
pub fn MotionEvent::get_historical_pressure_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_pressure_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_pressure_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_pressure_int.release_args()
  value
}

///|
let m_motion_event__get_historical_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalSize", b"(I)F", false,
)

///|
/// `#getHistoricalSize(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalSize(int)>
pub fn MotionEvent::get_historical_size(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_size.invoke_f32_i32(self.0, pos)
  value
}

///|
let m_motion_event__get_historical_size_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalSize", b"(II)F", false,
)

///|
/// Returns a historical size coordinate, as per `#getSize(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalSize(int,%20int)>
pub fn MotionEvent::get_historical_size_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_size_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_size_int.invoke_f32(self.0, args)
  m_motion_event__get_historical_size_int.release_args()
  value
}

///|
let m_motion_event__get_historical_tool_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalToolMajor", b"(I)F", false,
)

///|
/// `#getHistoricalToolMajor(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalToolMajor(int)>
pub fn MotionEvent::get_historical_tool_major(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_tool_major.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_tool_major_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalToolMajor", b"(II)F", false,
)

///|
/// Returns a historical tool major axis coordinate, as per `#getToolMajor(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalToolMajor(int,%20int)>
pub fn MotionEvent::get_historical_tool_major_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_tool_major_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_tool_major_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_tool_major_int.release_args()
  value
}

///|
let m_motion_event__get_historical_tool_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalToolMinor", b"(I)F", false,
)

///|
/// `#getHistoricalToolMinor(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalToolMinor(int)>
pub fn MotionEvent::get_historical_tool_minor(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_tool_minor.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_tool_minor_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalToolMinor", b"(II)F", false,
)

///|
/// Returns a historical tool minor axis coordinate, as per `#getToolMinor(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalToolMinor(int,%20int)>
pub fn MotionEvent::get_historical_tool_minor_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_tool_minor_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_tool_minor_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_tool_minor_int.release_args()
  value
}

///|
let m_motion_event__get_historical_touch_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalTouchMajor", b"(I)F", false,
)

///|
/// `#getHistoricalTouchMajor(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalTouchMajor(int)>
pub fn MotionEvent::get_historical_touch_major(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_touch_major.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_touch_major_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalTouchMajor", b"(II)F", false,
)

///|
/// Returns a historical touch major axis coordinate, as per `#getTouchMajor(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalTouchMajor(int,%20int)>
pub fn MotionEvent::get_historical_touch_major_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_touch_major_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_touch_major_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_touch_major_int.release_args()
  value
}

///|
let m_motion_event__get_historical_touch_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalTouchMinor", b"(I)F", false,
)

///|
/// `#getHistoricalTouchMinor(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalTouchMinor(int)>
pub fn MotionEvent::get_historical_touch_minor(
  self : MotionEvent,
  pos : Int32,
) -> Float {
  let value = m_motion_event__get_historical_touch_minor.invoke_f32_i32(
    self.0,
    pos,
  )
  value
}

///|
let m_motion_event__get_historical_touch_minor_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalTouchMinor", b"(II)F", false,
)

///|
/// Returns a historical touch minor axis coordinate, as per `#getTouchMinor(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalTouchMinor(int,%20int)>
pub fn MotionEvent::get_historical_touch_minor_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_touch_minor_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_touch_minor_int.invoke_f32(
    self.0,
    args,
  )
  m_motion_event__get_historical_touch_minor_int.release_args()
  value
}

///|
let m_motion_event__get_historical_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalX", b"(I)F", false,
)

///|
/// `#getHistoricalX(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalX(int)>
pub fn MotionEvent::get_historical_x(self : MotionEvent, pos : Int32) -> Float {
  let value = m_motion_event__get_historical_x.invoke_f32_i32(self.0, pos)
  value
}

///|
let m_motion_event__get_historical_x_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalX", b"(II)F", false,
)

///|
/// Returns a historical X coordinate, as per `#getX(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalX(int,%20int)>
pub fn MotionEvent::get_historical_x_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_x_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_x_int.invoke_f32(self.0, args)
  m_motion_event__get_historical_x_int.release_args()
  value
}

///|
let m_motion_event__get_historical_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalY", b"(I)F", false,
)

///|
/// `#getHistoricalY(int, int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalY(int)>
pub fn MotionEvent::get_historical_y(self : MotionEvent, pos : Int32) -> Float {
  let value = m_motion_event__get_historical_y.invoke_f32_i32(self.0, pos)
  value
}

///|
let m_motion_event__get_historical_y_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistoricalY", b"(II)F", false,
)

///|
/// Returns a historical Y coordinate, as per `#getY(int)`, that occurred between this event and the previous event for the given pointer.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistoricalY(int,%20int)>
pub fn MotionEvent::get_historical_y_int(
  self : MotionEvent,
  pointer_index : Int32,
  pos : Int32,
) -> Float {
  let args = m_motion_event__get_historical_y_int.borrow_args(2)
  args.set_i32(0, pointer_index)
  args.set_i32(1, pos)
  let value = m_motion_event__get_historical_y_int.invoke_f32(self.0, args)
  m_motion_event__get_historical_y_int.release_args()
  value
}

///|
let m_motion_event__get_orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getOrientation", b"(I)F", false,
)

///|
/// Returns the orientation of the touch area and tool area in radians clockwise from vertical for the given pointer index (use `#getPointerId(int)` to find the pointer identifier for this
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getOrientation(int)>
pub fn MotionEvent::get_orientation(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_orientation.invoke_f32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_pointer_coords : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPointerCoords", b"(ILandroid/view/MotionEvent$PointerCoords;)V",
  false,
)

///|
/// Populates a `PointerCoords` object with pointer coordinate data for the specified pointer index.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPointerCoords(int,%20android.view.MotionEvent.PointerCoords)>
pub fn[T : IsMotionEvent_PointerCoords] MotionEvent::get_pointer_coords(
  self : MotionEvent,
  pointer_index : Int32,
  out_pointer_coords : T,
) -> Unit {
  m_motion_event__get_pointer_coords.invoke_void_i32_obj(
    self.0,
    pointer_index,
    out_pointer_coords.as_motion_event_pointer_coords().as_jobject(),
  )
}

///|
let m_motion_event__get_pointer_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPointerId", b"(I)I", false,
)

///|
/// Return the pointer identifier associated with a particular pointer data index in this event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPointerId(int)>
pub fn MotionEvent::get_pointer_id(
  self : MotionEvent,
  pointer_index : Int32,
) -> Int32 {
  let value = m_motion_event__get_pointer_id.invoke_i32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_pointer_properties : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPointerProperties", b"(ILandroid/view/MotionEvent$PointerProperties;)V",
  false,
)

///|
/// Populates a `PointerProperties` object with pointer properties for the specified pointer index.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPointerProperties(int,%20android.view.MotionEvent.PointerProperties)>
pub fn[T : IsMotionEvent_PointerProperties] MotionEvent::get_pointer_properties(
  self : MotionEvent,
  pointer_index : Int32,
  out_pointer_properties : T,
) -> Unit {
  m_motion_event__get_pointer_properties.invoke_void_i32_obj(
    self.0,
    pointer_index,
    out_pointer_properties.as_motion_event_pointer_properties().as_jobject(),
  )
}

///|
let m_motion_event__get_pressure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPressure", b"(I)F", false,
)

///|
/// Returns the current pressure of this event for the given pointer index (use `#getPointerId(int)` to find the pointer identifier for this index).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPressure(int)>
pub fn MotionEvent::get_pressure(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_pressure.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
let m_motion_event__get_raw_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getRawX", b"(I)F", false,
)

///|
/// Returns the X coordinate of the pointer referenced by `pointerIndex` for this motion event.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getRawX(int)>
pub fn MotionEvent::get_raw_x(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_motion_event__get_raw_x.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
pub fn MotionEvent::get_raw_x_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_motion_event__get_raw_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getRawY", b"(I)F", false,
)

///|
/// Returns the Y coordinate of the pointer referenced by `pointerIndex` for this motion event.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getRawY(int)>
pub fn MotionEvent::get_raw_y(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_motion_event__get_raw_y.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
pub fn MotionEvent::get_raw_y_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_motion_event__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getSize", b"(I)F", false,
)

///|
/// Returns a scaled value of the approximate size for the given pointer index (use `#getPointerId(int)` to find the pointer identifier for this index).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getSize(int)>
pub fn MotionEvent::get_size(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_size.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
let m_motion_event__get_tool_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getToolMajor", b"(I)F", false,
)

///|
/// Returns the length of the major axis of an ellipse that describes the size of the approaching tool for the given pointer index (use `#getPointerId(int)` to find the pointer identifier
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getToolMajor(int)>
pub fn MotionEvent::get_tool_major(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_tool_major.invoke_f32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_tool_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getToolMinor", b"(I)F", false,
)

///|
/// Returns the length of the minor axis of an ellipse that describes the size of the approaching tool for the given pointer index (use `#getPointerId(int)` to find the pointer identifier
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getToolMinor(int)>
pub fn MotionEvent::get_tool_minor(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_tool_minor.invoke_f32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_tool_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getToolType", b"(I)I", false,
)

///|
/// Gets the tool type of a pointer for the given pointer index.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getToolType(int)>
pub fn MotionEvent::get_tool_type(
  self : MotionEvent,
  pointer_index : Int32,
) -> Int32 {
  let value = m_motion_event__get_tool_type.invoke_i32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_touch_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getTouchMajor", b"(I)F", false,
)

///|
/// Returns the length of the major axis of an ellipse that describes the touch area at the point of contact for the given pointer index (use `#getPointerId(int)` to find the pointer identifier
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getTouchMajor(int)>
pub fn MotionEvent::get_touch_major(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_touch_major.invoke_f32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_touch_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getTouchMinor", b"(I)F", false,
)

///|
/// Returns the length of the minor axis of an ellipse that describes the touch area at the point of contact for the given pointer index (use `#getPointerId(int)` to find the pointer identifier
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getTouchMinor(int)>
pub fn MotionEvent::get_touch_minor(
  self : MotionEvent,
  pointer_index : Int32,
) -> Float {
  let value = m_motion_event__get_touch_minor.invoke_f32_i32(
    self.0,
    pointer_index,
  )
  value
}

///|
let m_motion_event__get_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getX", b"(I)F", false,
)

///|
/// Returns the X coordinate of the pointer referenced by `pointerIndex` for this motion event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getX(int)>
pub fn MotionEvent::get_x(self : MotionEvent, pointer_index : Int32) -> Float {
  let value = m_motion_event__get_x.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
let m_motion_event__get_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getY", b"(I)F", false,
)

///|
/// Returns the Y coordinate of the pointer referenced by `pointerIndex` for this motion event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getY(int)>
pub fn MotionEvent::get_y(self : MotionEvent, pointer_index : Int32) -> Float {
  let value = m_motion_event__get_y.invoke_f32_i32(self.0, pointer_index)
  value
}

///|
let m_motion_event__history_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getHistorySize", b"()I", false,
)

///|
/// Returns the number of historical points in this event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getHistorySize()>
pub fn MotionEvent::history_size(self : MotionEvent) -> Int32 {
  let value = m_motion_event__history_size.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__is_button_pressed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"isButtonPressed", b"(I)Z", false,
)

///|
/// Checks if a mouse or stylus button (or combination of buttons) is pressed.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#isButtonPressed(int)>
pub fn MotionEvent::is_button_pressed(
  self : MotionEvent,
  button : Int32,
) -> Bool {
  let value = m_motion_event__is_button_pressed.invoke_bool_i32(self.0, button)
  value
}

///|
let m_motion_event__meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getMetaState", b"()I", false,
)

///|
/// Returns the state of any meta / modifier keys that were in effect when the event was generated.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getMetaState()>
pub fn MotionEvent::meta_state(self : MotionEvent) -> Int32 {
  let value = m_motion_event__meta_state.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__obtain : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, copying from an existing one.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] MotionEvent::obtain(other : T) -> MotionEvent? {
  let value = m_motion_event__obtain.invoke_static_obj_obj(
    other.as_motion_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_long_long_int_float_float_float_float_int_float_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJIFFFFIFFII)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in all of the basic values that define the motion.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20float,%20float,%20float,%20float,%20int,%20float,%20float,%20int,%20int)>
pub fn MotionEvent::obtain_long_long_int_float_float_float_float_int_float_float_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  x : Float,
  y : Float,
  pressure : Float,
  size : Float,
  meta_state : Int32,
  x_precision : Float,
  y_precision : Float,
  device_id : Int32,
  edge_flags : Int32,
) -> MotionEvent? {
  let args = m_motion_event__obtain_long_long_int_float_float_float_float_int_float_float_int_int.borrow_args(
    12,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_f32(3, x)
  args.set_f32(4, y)
  args.set_f32(5, pressure)
  args.set_f32(6, size)
  args.set_i32(7, meta_state)
  args.set_f32(8, x_precision)
  args.set_f32(9, y_precision)
  args.set_i32(10, device_id)
  args.set_i32(11, edge_flags)
  let value = m_motion_event__obtain_long_long_int_float_float_float_float_int_float_float_int_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_float_float_float_float_int_float_float_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_long_long_int_float_float_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJIFFI)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in a subset of the basic motion values.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20float,%20float,%20int)>
pub fn MotionEvent::obtain_long_long_int_float_float_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  x : Float,
  y : Float,
  meta_state : Int32,
) -> MotionEvent? {
  let args = m_motion_event__obtain_long_long_int_float_float_int.borrow_args(6)
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_f32(3, x)
  args.set_f32(4, y)
  args.set_i32(5, meta_state)
  let value = m_motion_event__obtain_long_long_int_float_float_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_float_float_int.release_args()
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_long_long_int_int_array_int_array_pointer_coords_int_float_float_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJII[I[Landroid/view/MotionEvent$PointerCoords;IFFIIII)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in all of the basic values that define the motion.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20int,%20int[],%20android.view.MotionEvent.PointerCoords[],%20int,%20float,%20float,%20int,%20int,%20int,%20int)>
pub fn MotionEvent::obtain_long_long_int_int_array_int_array_pointer_coords_int_float_float_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  pointer_count : Int32,
  pointer_ids : @JniRuntime.JIntArray,
  pointer_coords : @JniRuntime.JObjectArray[MotionEvent_PointerCoords],
  meta_state : Int32,
  x_precision : Float,
  y_precision : Float,
  device_id : Int32,
  edge_flags : Int32,
  source : Int32,
  flags : Int32,
) -> MotionEvent? {
  let args = m_motion_event__obtain_long_long_int_int_array_int_array_pointer_coords_int_float_float_int_int_int_int.borrow_args(
    13,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, pointer_count)
  let held4 = pointer_ids.as_jobject()
  args.set_obj(4, held4)
  let held5 = pointer_coords.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, meta_state)
  args.set_f32(7, x_precision)
  args.set_f32(8, y_precision)
  args.set_i32(9, device_id)
  args.set_i32(10, edge_flags)
  args.set_i32(11, source)
  args.set_i32(12, flags)
  let value = m_motion_event__obtain_long_long_int_int_array_int_array_pointer_coords_int_float_float_int_int_int_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_int_array_int_array_pointer_coords_int_float_float_int_int_int_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in all of the basic values that define the motion.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20int,%20android.view.MotionEvent.PointerProperties[],%20android.view.MotionEvent.PointerCoords[],%20int,%20int,%20float,%20float,%20int,%20int,%20int,%20int)>
pub fn MotionEvent::obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  pointer_count : Int32,
  pointer_properties : @JniRuntime.JObjectArray[MotionEvent_PointerProperties],
  pointer_coords : @JniRuntime.JObjectArray[MotionEvent_PointerCoords],
  meta_state : Int32,
  button_state : Int32,
  x_precision : Float,
  y_precision : Float,
  device_id : Int32,
  edge_flags : Int32,
  source : Int32,
  flags : Int32,
) -> MotionEvent? {
  let args = m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int.borrow_args(
    14,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, pointer_count)
  let held4 = pointer_properties.as_jobject()
  args.set_obj(4, held4)
  let held5 = pointer_coords.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, meta_state)
  args.set_i32(7, button_state)
  args.set_f32(8, x_precision)
  args.set_f32(9, y_precision)
  args.set_i32(10, device_id)
  args.set_i32(11, edge_flags)
  args.set_i32(12, source)
  args.set_i32(13, flags)
  let value = m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIIIII)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in all of the basic values that define the motion.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20int,%20android.view.MotionEvent.PointerProperties[],%20android.view.MotionEvent.PointerCoords[],%20int,%20int,%20float,%20float,%20int,%20int,%20int,%20int,%20int,%20int)>
pub fn MotionEvent::obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  pointer_count : Int32,
  pointer_properties : @JniRuntime.JObjectArray[MotionEvent_PointerProperties],
  pointer_coords : @JniRuntime.JObjectArray[MotionEvent_PointerCoords],
  meta_state : Int32,
  button_state : Int32,
  x_precision : Float,
  y_precision : Float,
  device_id : Int32,
  edge_flags : Int32,
  source : Int32,
  display_id : Int32,
  flags : Int32,
  classification : Int32,
) -> MotionEvent? raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int.borrow_args(
    16,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, pointer_count)
  let held4 = pointer_properties.as_jobject()
  args.set_obj(4, held4)
  let held5 = pointer_coords.as_jobject()
  args.set_obj(5, held5)
  args.set_i32(6, meta_state)
  args.set_i32(7, button_state)
  args.set_f32(8, x_precision)
  args.set_f32(9, y_precision)
  args.set_i32(10, device_id)
  args.set_i32(11, edge_flags)
  args.set_i32(12, source)
  args.set_i32(13, display_id)
  args.set_i32(14, flags)
  args.set_i32(15, classification)
  let value = m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int.release_args()
  @JniRuntime.keepalive(held4)
  @JniRuntime.keepalive(held5)
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
pub fn MotionEvent::obtain_long_long_int_int_array_pointer_properties_array_pointer_coords_int_int_float_float_int_int_int_int_int_int_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_motion_event__obtain_long_long_int_int_float_float_float_float_int_float_float_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtain", b"(JJIIFFFFIFFII)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, filling in all of the basic values that define the motion.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtain(long,%20long,%20int,%20int,%20float,%20float,%20float,%20float,%20int,%20float,%20float,%20int,%20int)>
pub fn MotionEvent::obtain_long_long_int_int_float_float_float_float_int_float_float_int_int(
  down_time : Int64,
  event_time : Int64,
  action : Int32,
  pointer_count : Int32,
  x : Float,
  y : Float,
  pressure : Float,
  size : Float,
  meta_state : Int32,
  x_precision : Float,
  y_precision : Float,
  device_id : Int32,
  edge_flags : Int32,
) -> MotionEvent? {
  let args = m_motion_event__obtain_long_long_int_int_float_float_float_float_int_float_float_int_int.borrow_args(
    13,
  )
  args.set_i64(0, down_time)
  args.set_i64(1, event_time)
  args.set_i32(2, action)
  args.set_i32(3, pointer_count)
  args.set_f32(4, x)
  args.set_f32(5, y)
  args.set_f32(6, pressure)
  args.set_f32(7, size)
  args.set_i32(8, meta_state)
  args.set_f32(9, x_precision)
  args.set_f32(10, y_precision)
  args.set_i32(11, device_id)
  args.set_i32(12, edge_flags)
  let value = m_motion_event__obtain_long_long_int_int_float_float_float_float_int_float_float_int_int.invoke_static_obj(
    args,
  )
  m_motion_event__obtain_long_long_int_int_float_float_float_float_int_float_float_int_int.release_args()
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__obtain_no_history : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"obtainNoHistory", b"(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;",
  true,
)

///|
/// Create a new MotionEvent, copying from an existing one, but not including any historical point information.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#obtainNoHistory(android.view.MotionEvent)>
pub fn[T : IsMotionEvent] MotionEvent::obtain_no_history(
  other : T,
) -> MotionEvent? {
  let value = m_motion_event__obtain_no_history.invoke_static_obj_obj(
    other.as_motion_event().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(MotionEvent::from_jobject(obj))
  }
}

///|
let m_motion_event__offset_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"offsetLocation", b"(FF)V", false,
)

///|
/// Adjust this event's location.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#offsetLocation(float,%20float)>
pub fn MotionEvent::offset_location(
  self : MotionEvent,
  delta_x : Float,
  delta_y : Float,
) -> Unit {
  m_motion_event__offset_location.invoke_void_f32_f32(self.0, delta_x, delta_y)
}

///|
let m_motion_event__orientation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getOrientation", b"()F", false,
)

///|
/// `#getOrientation(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getOrientation()>
pub fn MotionEvent::orientation(self : MotionEvent) -> Float {
  let value = m_motion_event__orientation.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__pointer_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPointerCount", b"()I", false,
)

///|
/// The number of pointers of data contained in this event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPointerCount()>
pub fn MotionEvent::pointer_count(self : MotionEvent) -> Int32 {
  let value = m_motion_event__pointer_count.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__pressure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getPressure", b"()F", false,
)

///|
/// `#getPressure(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getPressure()>
pub fn MotionEvent::pressure(self : MotionEvent) -> Float {
  let value = m_motion_event__pressure.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__raw_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getRawX", b"()F", false,
)

///|
/// Equivalent to `#getRawX(int)` for pointer index 0 (regardless of the pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getRawX()>
pub fn MotionEvent::raw_x(self : MotionEvent) -> Float {
  let value = m_motion_event__raw_x.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__raw_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getRawY", b"()F", false,
)

///|
/// Equivalent to `#getRawY(int)` for pointer index 0 (regardless of the pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getRawY()>
pub fn MotionEvent::raw_y(self : MotionEvent) -> Float {
  let value = m_motion_event__raw_y.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__recycle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"recycle", b"()V", false,
)

///|
/// Recycle the MotionEvent, to be re-used by a later caller.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#recycle()>
pub fn MotionEvent::recycle(self : MotionEvent) -> Unit {
  m_motion_event__recycle.invoke_void_0(self.0)
}

///|
let m_motion_event__set_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"setAction", b"(I)V", false,
)

///|
/// Sets this event's action.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#setAction(int)>
pub fn MotionEvent::set_action(self : MotionEvent, action : Int32) -> Unit {
  m_motion_event__set_action.invoke_void_i32(self.0, action)
}

///|
let m_motion_event__set_edge_flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"setEdgeFlags", b"(I)V", false,
)

///|
/// Sets the bitfield indicating which edges, if any, were touched by this MotionEvent.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#setEdgeFlags(int)>
pub fn MotionEvent::set_edge_flags(self : MotionEvent, flags : Int32) -> Unit {
  m_motion_event__set_edge_flags.invoke_void_i32(self.0, flags)
}

///|
let m_motion_event__set_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"setLocation", b"(FF)V", false,
)

///|
/// Set this event's location.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#setLocation(float,%20float)>
pub fn MotionEvent::set_location(
  self : MotionEvent,
  x : Float,
  y : Float,
) -> Unit {
  m_motion_event__set_location.invoke_void_f32_f32(self.0, x, y)
}

///|
let m_motion_event__set_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"setSource", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#setSource(int)>
pub fn MotionEvent::set_source(self : MotionEvent, source : Int32) -> Unit {
  m_motion_event__set_source.invoke_void_i32(self.0, source)
}

///|
let m_motion_event__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getSize", b"()F", false,
)

///|
/// `#getSize(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getSize()>
pub fn MotionEvent::size(self : MotionEvent) -> Float {
  let value = m_motion_event__size.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getSource", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getSource()>
pub fn MotionEvent::source(self : MotionEvent) -> Int32 {
  let value = m_motion_event__source.invoke_i32_0(self.0)
  value
}

///|
let m_motion_event__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#toString()>
pub fn MotionEvent::to_string_(self : MotionEvent) -> String? {
  let value = m_motion_event__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_motion_event__tool_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getToolMajor", b"()F", false,
)

///|
/// `#getToolMajor(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getToolMajor()>
pub fn MotionEvent::tool_major(self : MotionEvent) -> Float {
  let value = m_motion_event__tool_major.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__tool_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getToolMinor", b"()F", false,
)

///|
/// `#getToolMinor(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getToolMinor()>
pub fn MotionEvent::tool_minor(self : MotionEvent) -> Float {
  let value = m_motion_event__tool_minor.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__touch_major : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getTouchMajor", b"()F", false,
)

///|
/// `#getTouchMajor(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getTouchMajor()>
pub fn MotionEvent::touch_major(self : MotionEvent) -> Float {
  let value = m_motion_event__touch_major.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__touch_minor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getTouchMinor", b"()F", false,
)

///|
/// `#getTouchMinor(int)` for the first pointer index (may be an arbitrary pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getTouchMinor()>
pub fn MotionEvent::touch_minor(self : MotionEvent) -> Float {
  let value = m_motion_event__touch_minor.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"transform", b"(Landroid/graphics/Matrix;)V", false,
)

///|
/// Applies a transformation matrix to all of the points in the event.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#transform(android.graphics.Matrix)>
pub fn[T : @AndroidGraphics.IsMatrix] MotionEvent::transform(
  self : MotionEvent,
  matrix : T,
) -> Unit {
  m_motion_event__transform.invoke_void_obj(
    self.0,
    matrix.as_matrix().as_jobject(),
  )
}

///|
let m_motion_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MotionEvent::write_to_parcel(
  self : MotionEvent,
  out : T,
  flags : Int32,
) -> Unit {
  m_motion_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
let m_motion_event__x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getX", b"()F", false,
)

///|
/// Equivalent to `#getX(int)` for pointer index 0 (regardless of the pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getX()>
pub fn MotionEvent::x(self : MotionEvent) -> Float {
  let value = m_motion_event__x.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__x_precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getXPrecision", b"()F", false,
)

///|
/// Return the precision of the X coordinates being reported.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getXPrecision()>
pub fn MotionEvent::x_precision(self : MotionEvent) -> Float {
  let value = m_motion_event__x_precision.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getY", b"()F", false,
)

///|
/// Equivalent to `#getY(int)` for pointer index 0 (regardless of the pointer identifier).
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getY()>
pub fn MotionEvent::y(self : MotionEvent) -> Float {
  let value = m_motion_event__y.invoke_f32_0(self.0)
  value
}

///|
let m_motion_event__y_precision : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/MotionEvent", b"getYPrecision", b"()F", false,
)

///|
/// Return the precision of the Y coordinates being reported.
/// Docs: <https://developer.android.com/reference/android/view/MotionEvent#getYPrecision()>
pub fn MotionEvent::y_precision(self : MotionEvent) -> Float {
  let value = m_motion_event__y_precision.invoke_f32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MotionEvent::cast(obj : T) -> MotionEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Gets the device that this event came from.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getDevice()>
pub fn MotionEvent::device(self : MotionEvent) -> InputDevice? {
  self.as_input_event().device()
}

///|
/// Determines whether the event is from the given source.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#isFromSource(int)>
pub fn MotionEvent::is_from_source(self : MotionEvent, source : Int32) -> Bool {
  self.as_input_event().is_from_source(source)
}

///|
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#describeContents()>
pub fn MotionEvent::describe_contents(self : MotionEvent) -> Int32 {
  self.as_input_event().describe_contents()
}
