///|
/// MotionEvent that has been verified by the system.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent>
/// java: android.view.VerifiedMotionEvent
pub struct VerifiedMotionEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VerifiedMotionEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VerifiedMotionEvent with fn from_jobject(
  obj,
) {
  VerifiedMotionEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for VerifiedMotionEvent with fn static_class_name() {
  Some(b"android/view/VerifiedMotionEvent")
}

///|
pub impl Eq for VerifiedMotionEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VerifiedMotionEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VerifiedMotionEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VerifiedMotionEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VerifiedMotionEvent with Eq::{equal, not_equal}

///|
pub extend VerifiedMotionEvent with Hash::{hash_combine, hash}

///|
pub extend VerifiedMotionEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for VerifiedMotionEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VerifiedMotionEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VerifiedMotionEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsVerifiedMotionEvent {
  fn as_verified_motion_event(Self) -> VerifiedMotionEvent
}

///|
pub impl IsVerifiedMotionEvent for VerifiedMotionEvent with fn as_verified_motion_event(
  self,
) {
  self
}

///|
pub extend VerifiedMotionEvent with IsVerifiedMotionEvent::{
  as_verified_motion_event,
}

///|
pub impl @AndroidOs.IsParcelable for VerifiedMotionEvent with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VerifiedMotionEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsVerifiedInputEvent for VerifiedMotionEvent with fn as_verified_input_event(
  self,
) {
  VerifiedInputEvent::from_jobject(self.0)
}

///|
pub extend VerifiedMotionEvent with IsVerifiedInputEvent::{
  as_verified_input_event,
}

///|
pub impl @JavaLang.IsObject for VerifiedMotionEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VerifiedMotionEvent with @JavaLang.IsObject::{as_object}

///|
let f_verified_motion_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/VerifiedMotionEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/VerifiedMotionEvent;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#CREATOR>
pub fn VerifiedMotionEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_verified_motion_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn VerifiedMotionEvent::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__action_masked : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getActionMasked", b"()I", false,
)

///|
/// The masked action being performed, without pointer index information.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getActionMasked()>
pub fn VerifiedMotionEvent::action_masked(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__action_masked.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::action_masked_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__button_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getButtonState", b"()I", false,
)

///|
/// The state of all buttons that are pressed such as a mouse or stylus button.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getButtonState()>
pub fn VerifiedMotionEvent::button_state(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__button_state.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::button_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#describeContents()>
pub fn VerifiedMotionEvent::describe_contents(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__down_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getDownTimeNanos", b"()J", false,
)

///|
/// The time that the gesture started, in nanoseconds.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getDownTimeNanos()>
pub fn VerifiedMotionEvent::down_time_nanos(
  self : VerifiedMotionEvent,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__down_time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::down_time_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VerifiedMotionEvent::equals(
  self : VerifiedMotionEvent,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_verified_motion_event__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn VerifiedMotionEvent::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__get_flag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getFlag", b"(I)Ljava/lang/Boolean;", false,
)

///|
/// Get a specific flag of this motion event, if possible.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getFlag(int)>
pub fn VerifiedMotionEvent::get_flag(
  self : VerifiedMotionEvent,
  flag : Int32,
) -> @JavaLang.Boolean? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__get_flag.invoke_obj_i32(self.0, flag)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Boolean::from_jobject(obj))
  }
}

///|
pub fn VerifiedMotionEvent::get_flag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#hashCode()>
pub fn VerifiedMotionEvent::hash_code(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getMetaState", b"()I", false,
)

///|
/// The state of any meta / modifier keys that were in effect when the event was generated.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getMetaState()>
pub fn VerifiedMotionEvent::meta_state(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__meta_state.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::meta_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__raw_x : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getRawX", b"()F", false,
)

///|
/// The raw X coordinate of the primary pointer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getRawX()>
pub fn VerifiedMotionEvent::raw_x(
  self : VerifiedMotionEvent,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__raw_x.invoke_f32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::raw_x_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__raw_y : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"getRawY", b"()F", false,
)

///|
/// The raw Y coordinate of the primary pointer.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#getRawY()>
pub fn VerifiedMotionEvent::raw_y(
  self : VerifiedMotionEvent,
) -> Float raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_motion_event__raw_y.invoke_f32_0(self.0)
  value
}

///|
pub fn VerifiedMotionEvent::raw_y_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_motion_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedMotionEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedMotionEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VerifiedMotionEvent::write_to_parcel(
  self : VerifiedMotionEvent,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_verified_motion_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn VerifiedMotionEvent::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VerifiedMotionEvent::cast(
  obj : T,
) -> VerifiedMotionEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the id of the device that generated this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDeviceId()>
pub fn VerifiedMotionEvent::device_id(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().device_id()
}

///|
/// Get the time this event occurred, in the `android.os.SystemClock#uptimeMillis()` time base.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getEventTimeNanos()>
pub fn VerifiedMotionEvent::event_time_nanos(
  self : VerifiedMotionEvent,
) -> Int64 raise @JniRuntime.JniError {
  self.as_verified_input_event().event_time_nanos()
}

///|
/// Get the source of the event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getSource()>
pub fn VerifiedMotionEvent::source(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().source()
}

///|
/// Get the display id that is associated with this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDisplayId()>
pub fn VerifiedMotionEvent::display_id(
  self : VerifiedMotionEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().display_id()
}
