///|
/// Use with `KeyEvent#dispatch(Callback, DispatcherState, Object)` for more advanced key dispatching, such as long presses.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState>
/// java: android.view.KeyEvent$DispatcherState
pub struct KeyEvent_DispatcherState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for KeyEvent_DispatcherState with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent_DispatcherState with fn from_jobject(
  obj,
) {
  KeyEvent_DispatcherState(obj)
}

///|
pub impl @JniRuntime.JavaObject for KeyEvent_DispatcherState with fn static_class_name() {
  Some(b"android/view/KeyEvent$DispatcherState")
}

///|
pub impl Eq for KeyEvent_DispatcherState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for KeyEvent_DispatcherState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for KeyEvent_DispatcherState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend KeyEvent_DispatcherState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend KeyEvent_DispatcherState with Eq::{equal, not_equal}

///|
pub extend KeyEvent_DispatcherState with Hash::{hash_combine, hash}

///|
pub extend KeyEvent_DispatcherState with Show::{output, to_string}

///|
pub impl @debug.Debug for KeyEvent_DispatcherState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "KeyEvent_DispatcherState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend KeyEvent_DispatcherState with @debug.Debug::{to_repr}

///|
pub(open) trait IsKeyEvent_DispatcherState {
  fn as_key_event_dispatcher_state(Self) -> KeyEvent_DispatcherState
}

///|
pub impl IsKeyEvent_DispatcherState for KeyEvent_DispatcherState with fn as_key_event_dispatcher_state(
  self,
) {
  self
}

///|
pub extend KeyEvent_DispatcherState with IsKeyEvent_DispatcherState::{
  as_key_event_dispatcher_state,
}

///|
pub impl @JavaLang.IsObject for KeyEvent_DispatcherState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend KeyEvent_DispatcherState with @JavaLang.IsObject::{as_object}

///|
let m_key_event_dispatcher_state__handle_up_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"handleUpEvent", b"(Landroid/view/KeyEvent;)V",
  false,
)

///|
/// Handle key up event to stop tracking.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#handleUpEvent(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_DispatcherState::handle_up_event(
  self : KeyEvent_DispatcherState,
  event : T,
) -> Unit {
  m_key_event_dispatcher_state__handle_up_event.invoke_void_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_key_event_dispatcher_state__is_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"isTracking", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Return true if the key event is for a key code that is currently being tracked by the dispatcher.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#isTracking(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_DispatcherState::is_tracking(
  self : KeyEvent_DispatcherState,
  event : T,
) -> Bool {
  let value = m_key_event_dispatcher_state__is_tracking.invoke_bool_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
  value
}

///|
let m_key_event_dispatcher_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#DispatcherState()>
pub fn KeyEvent_DispatcherState::new() -> KeyEvent_DispatcherState {
  let made = m_key_event_dispatcher_state__new.invoke_new_0()
  match made {
    Some(obj) => KeyEvent_DispatcherState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      KeyEvent_DispatcherState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_key_event_dispatcher_state__performed_long_press : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"performedLongPress", b"(Landroid/view/KeyEvent;)V",
  false,
)

///|
/// Keep track of the given event's key code as having performed an action with a long press, so no action should occur on the up.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#performedLongPress(android.view.KeyEvent)>
pub fn[T : IsKeyEvent] KeyEvent_DispatcherState::performed_long_press(
  self : KeyEvent_DispatcherState,
  event : T,
) -> Unit {
  m_key_event_dispatcher_state__performed_long_press.invoke_void_obj(
    self.0,
    event.as_key_event().as_jobject(),
  )
}

///|
let m_key_event_dispatcher_state__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"reset", b"()V", false,
)

///|
/// Reset back to initial state.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#reset()>
pub fn KeyEvent_DispatcherState::reset(self : KeyEvent_DispatcherState) -> Unit {
  m_key_event_dispatcher_state__reset.invoke_void_0(self.0)
}

///|
let m_key_event_dispatcher_state__reset_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"reset", b"(Ljava/lang/Object;)V", false,
)

///|
/// Stop any tracking associated with this target.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#reset(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] KeyEvent_DispatcherState::reset_object(
  self : KeyEvent_DispatcherState,
  target : T,
) -> Unit {
  m_key_event_dispatcher_state__reset_object.invoke_void_obj(
    self.0,
    target.as_object().as_jobject(),
  )
}

///|
let m_key_event_dispatcher_state__start_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/KeyEvent$DispatcherState", b"startTracking", b"(Landroid/view/KeyEvent;Ljava/lang/Object;)V",
  false,
)

///|
/// Start tracking the key code associated with the given event.
/// Docs: <https://developer.android.com/reference/android/view/KeyEvent.DispatcherState#startTracking(android.view.KeyEvent,%20java.lang.Object)>
pub fn[T0 : IsKeyEvent, T1 : @JavaLang.IsObject] KeyEvent_DispatcherState::start_tracking(
  self : KeyEvent_DispatcherState,
  event : T0,
  target : T1,
) -> Unit {
  m_key_event_dispatcher_state__start_tracking.invoke_void_obj_obj(
    self.0,
    event.as_key_event().as_jobject(),
    target.as_object().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] KeyEvent_DispatcherState::cast(
  obj : T,
) -> KeyEvent_DispatcherState? {
  @JniRuntime.cast(obj.as_jobject())
}
