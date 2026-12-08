///|
/// Common base class for input events.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent>
/// java: android.view.InputEvent
pub struct InputEvent(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputEvent with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputEvent with fn from_jobject(obj) {
  InputEvent(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputEvent with fn static_class_name() {
  Some(b"android/view/InputEvent")
}

///|
pub impl Eq for InputEvent with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputEvent with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputEvent with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputEvent with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputEvent with Eq::{equal, not_equal}

///|
pub extend InputEvent with Hash::{hash_combine, hash}

///|
pub extend InputEvent with Show::{output, to_string}

///|
pub impl @debug.Debug for InputEvent with fn to_repr(self) {
  @debug.Repr::opaque_("InputEvent", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputEvent with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputEvent {
  fn as_input_event(Self) -> InputEvent
}

///|
pub impl IsInputEvent for InputEvent with fn as_input_event(self) {
  self
}

///|
pub extend InputEvent with IsInputEvent::{as_input_event}

///|
pub impl @AndroidOs.IsParcelable for InputEvent with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend InputEvent with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for InputEvent with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputEvent with @JavaLang.IsObject::{as_object}

///|
let f_input_event__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/view/InputEvent", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/view/InputEvent;>;
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#CREATOR>
pub fn InputEvent::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_input_event__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_input_event__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#describeContents()>
pub fn InputEvent::describe_contents(self : InputEvent) -> Int32 {
  let value = m_input_event__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_input_event__device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"getDevice", b"()Landroid/view/InputDevice;", false,
)

///|
/// Gets the device that this event came from.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getDevice()>
pub fn InputEvent::device(self : InputEvent) -> InputDevice? {
  let value = m_input_event__device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(InputDevice::from_jobject(obj))
  }
}

///|
let m_input_event__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"getDeviceId", b"()I", false,
)

///|
/// Gets the id for the device that this event came from.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getDeviceId()>
pub fn InputEvent::device_id(self : InputEvent) -> Int32 {
  let value = m_input_event__device_id.invoke_i32_0(self.0)
  value
}

///|
let m_input_event__event_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"getEventTime", b"()J", false,
)

///|
/// Retrieve the time this event occurred, in the `android.os.SystemClock#uptimeMillis` time base.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getEventTime()>
pub fn InputEvent::event_time(self : InputEvent) -> Int64 {
  let value = m_input_event__event_time.invoke_i64_0(self.0)
  value
}

///|
let m_input_event__is_from_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"isFromSource", b"(I)Z", false,
)

///|
/// Determines whether the event is from the given source.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#isFromSource(int)>
pub fn InputEvent::is_from_source(self : InputEvent, source : Int32) -> Bool {
  let value = m_input_event__is_from_source.invoke_bool_i32(self.0, source)
  value
}

///|
let m_input_event__source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputEvent", b"getSource", b"()I", false,
)

///|
/// Gets the source of the event.
/// Docs: <https://developer.android.com/reference/android/view/InputEvent#getSource()>
pub fn InputEvent::source(self : InputEvent) -> Int32 {
  let value = m_input_event__source.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] InputEvent::cast(obj : T) -> InputEvent? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Flatten this object in to a Parcel.
/// Docs: <https://developer.android.com/reference/android/os/Parcelable#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] InputEvent::write_to_parcel(
  self : InputEvent,
  dest : T,
  flags : Int32,
) -> Unit {
  self.as_parcelable().write_to_parcel(dest, flags)
}
