///|
/// KeyEvent that has been verified by the system.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent>
/// java: android.view.VerifiedKeyEvent
pub struct VerifiedKeyEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VerifiedKeyEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VerifiedKeyEvent with fn from_jobject(obj) {
  VerifiedKeyEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for VerifiedKeyEvent with fn static_class_name() {
  Some(b"android/view/VerifiedKeyEvent")
}

///|
pub impl Eq for VerifiedKeyEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VerifiedKeyEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VerifiedKeyEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VerifiedKeyEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VerifiedKeyEvent with Eq::{equal, not_equal}

///|
pub extend VerifiedKeyEvent with Hash::{hash_combine, hash}

///|
pub extend VerifiedKeyEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for VerifiedKeyEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VerifiedKeyEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VerifiedKeyEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsVerifiedKeyEvent {
  fn as_verified_key_event(Self) -> VerifiedKeyEvent
}

///|
pub impl IsVerifiedKeyEvent for VerifiedKeyEvent with fn as_verified_key_event(
  self,
) {
  self
}

///|
pub extend VerifiedKeyEvent with IsVerifiedKeyEvent::{as_verified_key_event}

///|
pub impl @AndroidOs.IsParcelable for VerifiedKeyEvent with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VerifiedKeyEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl IsVerifiedInputEvent for VerifiedKeyEvent with fn as_verified_input_event(
  self,
) {
  VerifiedInputEvent::from_jobject(self.0)
}

///|
pub extend VerifiedKeyEvent with IsVerifiedInputEvent::{as_verified_input_event}

///|
pub impl @JavaLang.IsObject for VerifiedKeyEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VerifiedKeyEvent with @JavaLang.IsObject::{as_object}

///|
let f_verified_key_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/VerifiedKeyEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/VerifiedKeyEvent;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#CREATOR>
pub fn VerifiedKeyEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_verified_key_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn VerifiedKeyEvent::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getAction", b"()I", false,
)

///|
/// The action of this key event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getAction()>
pub fn VerifiedKeyEvent::action(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__action.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::action_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#describeContents()>
pub fn VerifiedKeyEvent::describe_contents(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__down_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getDownTimeNanos", b"()J", false,
)

///|
/// Retrieve the time of the most recent key down event, in the `android.os.SystemClock#uptimeMillis` time base, but in nanoseconds.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getDownTimeNanos()>
pub fn VerifiedKeyEvent::down_time_nanos(
  self : VerifiedKeyEvent,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__down_time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::down_time_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VerifiedKeyEvent::equals(
  self : VerifiedKeyEvent,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_verified_key_event__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn VerifiedKeyEvent::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__get_flag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getFlag", b"(I)Ljava/lang/Boolean;", false,
)

///|
/// Get a specific flag of this key event, if possible.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getFlag(int)>
pub fn VerifiedKeyEvent::get_flag(
  self : VerifiedKeyEvent,
  flag : Int32,
) -> @JavaLang.Boolean? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__get_flag.invoke_obj_i32(self.0, flag)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Boolean::from_jobject(obj))
  }
}

///|
pub fn VerifiedKeyEvent::get_flag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#hashCode()>
pub fn VerifiedKeyEvent::hash_code(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__key_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getKeyCode", b"()I", false,
)

///|
/// Retrieve the key code of the key event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getKeyCode()>
pub fn VerifiedKeyEvent::key_code(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__key_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::key_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__meta_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getMetaState", b"()I", false,
)

///|
/// Returns the state of the meta keys.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getMetaState()>
pub fn VerifiedKeyEvent::meta_state(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__meta_state.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::meta_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__repeat_count : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getRepeatCount", b"()I", false,
)

///|
/// Retrieve the repeat count of the event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getRepeatCount()>
pub fn VerifiedKeyEvent::repeat_count(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__repeat_count.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::repeat_count_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__scan_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"getScanCode", b"()I", false,
)

///|
/// Retrieve the hardware key id of this key event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#getScanCode()>
pub fn VerifiedKeyEvent::scan_code(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_key_event__scan_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedKeyEvent::scan_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_key_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedKeyEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedKeyEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VerifiedKeyEvent::write_to_parcel(
  self : VerifiedKeyEvent,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_verified_key_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn VerifiedKeyEvent::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VerifiedKeyEvent::cast(
  obj : T,
) -> VerifiedKeyEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Get the id of the device that generated this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDeviceId()>
pub fn VerifiedKeyEvent::device_id(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().device_id()
}

///|
/// Get the time this event occurred, in the `android.os.SystemClock#uptimeMillis()` time base.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getEventTimeNanos()>
pub fn VerifiedKeyEvent::event_time_nanos(
  self : VerifiedKeyEvent,
) -> Int64 raise @JniRuntime.JniError {
  self.as_verified_input_event().event_time_nanos()
}

///|
/// Get the source of the event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getSource()>
pub fn VerifiedKeyEvent::source(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().source()
}

///|
/// Get the display id that is associated with this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDisplayId()>
pub fn VerifiedKeyEvent::display_id(
  self : VerifiedKeyEvent,
) -> Int32 raise @JniRuntime.JniError {
  self.as_verified_input_event().display_id()
}
