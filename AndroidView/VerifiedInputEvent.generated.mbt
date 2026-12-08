///|
/// Base class for verified events.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent>
/// java: android.view.VerifiedInputEvent
pub struct VerifiedInputEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VerifiedInputEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VerifiedInputEvent with fn from_jobject(obj) {
  VerifiedInputEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for VerifiedInputEvent with fn static_class_name() {
  Some(b"android/view/VerifiedInputEvent")
}

///|
pub impl Eq for VerifiedInputEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VerifiedInputEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VerifiedInputEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VerifiedInputEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VerifiedInputEvent with Eq::{equal, not_equal}

///|
pub extend VerifiedInputEvent with Hash::{hash_combine, hash}

///|
pub extend VerifiedInputEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for VerifiedInputEvent with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VerifiedInputEvent",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VerifiedInputEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsVerifiedInputEvent {
  fn as_verified_input_event(Self) -> VerifiedInputEvent
}

///|
pub impl IsVerifiedInputEvent for VerifiedInputEvent with fn as_verified_input_event(
  self,
) {
  self
}

///|
pub extend VerifiedInputEvent with IsVerifiedInputEvent::{
  as_verified_input_event,
}

///|
pub impl @AndroidOs.IsParcelable for VerifiedInputEvent with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VerifiedInputEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VerifiedInputEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VerifiedInputEvent with @JavaLang.IsObject::{as_object}

///|
let f_verified_input_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/VerifiedInputEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/VerifiedInputEvent;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#CREATOR>
pub fn VerifiedInputEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_verified_input_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn VerifiedInputEvent::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#describeContents()>
pub fn VerifiedInputEvent::describe_contents(
  self : VerifiedInputEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"getDeviceId", b"()I", false,
)

///|
/// Get the id of the device that generated this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDeviceId()>
pub fn VerifiedInputEvent::device_id(
  self : VerifiedInputEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__device_id.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::device_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__display_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"getDisplayId", b"()I", false,
)

///|
/// Get the display id that is associated with this event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getDisplayId()>
pub fn VerifiedInputEvent::display_id(
  self : VerifiedInputEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__display_id.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::display_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VerifiedInputEvent::equals(
  self : VerifiedInputEvent,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_verified_input_event__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn VerifiedInputEvent::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__event_time_nanos : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"getEventTimeNanos", b"()J", false,
)

///|
/// Get the time this event occurred, in the `android.os.SystemClock#uptimeMillis()` time base.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getEventTimeNanos()>
pub fn VerifiedInputEvent::event_time_nanos(
  self : VerifiedInputEvent,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__event_time_nanos.invoke_i64_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::event_time_nanos_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#hashCode()>
pub fn VerifiedInputEvent::hash_code(
  self : VerifiedInputEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"getSource", b"()I", false,
)

///|
/// Get the source of the event.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#getSource()>
pub fn VerifiedInputEvent::source(
  self : VerifiedInputEvent,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_verified_input_event__source.invoke_i32_0(self.0)
  value
}

///|
pub fn VerifiedInputEvent::source_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_verified_input_event__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/VerifiedInputEvent", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/VerifiedInputEvent#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VerifiedInputEvent::write_to_parcel(
  self : VerifiedInputEvent,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_verified_input_event__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn VerifiedInputEvent::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] VerifiedInputEvent::cast(
  obj : T,
) -> VerifiedInputEvent? {
  @JniRuntime.cast(obj.as_jobject())
}
