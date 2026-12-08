///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback>
/// java: android.location.GnssMeasurementsEvent$Callback
pub struct GnssMeasurementsEvent_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Callback with fn from_jobject(
  obj,
) {
  GnssMeasurementsEvent_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementsEvent_Callback with fn static_class_name() {
  Some(b"android/location/GnssMeasurementsEvent$Callback")
}

///|
pub impl Eq for GnssMeasurementsEvent_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurementsEvent_Callback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurementsEvent_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurementsEvent_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurementsEvent_Callback with Eq::{equal, not_equal}

///|
pub extend GnssMeasurementsEvent_Callback with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurementsEvent_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurementsEvent_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurementsEvent_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurementsEvent_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurementsEvent_Callback {
  fn as_gnss_measurements_event_callback(Self) -> GnssMeasurementsEvent_Callback
}

///|
pub impl IsGnssMeasurementsEvent_Callback for GnssMeasurementsEvent_Callback with fn as_gnss_measurements_event_callback(
  self,
) {
  self
}

///|
pub extend GnssMeasurementsEvent_Callback with IsGnssMeasurementsEvent_Callback::{
  as_gnss_measurements_event_callback,
}

///|
pub impl @JavaLang.IsObject for GnssMeasurementsEvent_Callback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurementsEvent_Callback with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#STATUS_LOCATION_DISABLED>
pub const GnssMeasurementsEvent_Callback_STATUS_LOCATION_DISABLED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#STATUS_NOT_ALLOWED>
pub const GnssMeasurementsEvent_Callback_STATUS_NOT_ALLOWED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#STATUS_NOT_SUPPORTED>
pub const GnssMeasurementsEvent_Callback_STATUS_NOT_SUPPORTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#STATUS_READY>
pub const GnssMeasurementsEvent_Callback_STATUS_READY : Int32 = 1

///|
let m_gnss_measurements_event_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#Callback()>
pub fn GnssMeasurementsEvent_Callback::new() -> GnssMeasurementsEvent_Callback {
  let made = m_gnss_measurements_event_callback__new.invoke_new_0()
  match made {
    Some(obj) => GnssMeasurementsEvent_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementsEvent_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gnss_measurements_event_callback__on_gnss_measurements_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Callback", b"onGnssMeasurementsReceived",
  b"(Landroid/location/GnssMeasurementsEvent;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#onGnssMeasurementsReceived(android.location.GnssMeasurementsEvent)>
pub fn[T : IsGnssMeasurementsEvent] GnssMeasurementsEvent_Callback::on_gnss_measurements_received(
  self : GnssMeasurementsEvent_Callback,
  event_args : T,
) -> Unit {
  m_gnss_measurements_event_callback__on_gnss_measurements_received.invoke_void_obj(
    self.0,
    event_args.as_gnss_measurements_event().as_jobject(),
  )
}

///|
let m_gnss_measurements_event_callback__on_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementsEvent$Callback", b"onStatusChanged", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementsEvent.Callback#onStatusChanged(int)>
pub fn GnssMeasurementsEvent_Callback::on_status_changed(
  self : GnssMeasurementsEvent_Callback,
  status : Int32,
) -> Unit {
  m_gnss_measurements_event_callback__on_status_changed.invoke_void_i32(
    self.0,
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurementsEvent_Callback::cast(
  obj : T,
) -> GnssMeasurementsEvent_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
