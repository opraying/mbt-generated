///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback>
/// java: android.location.GnssStatus$Callback
pub struct GnssStatus_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Callback with fn from_jobject(
  obj,
) {
  GnssStatus_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssStatus_Callback with fn static_class_name() {
  Some(b"android/location/GnssStatus$Callback")
}

///|
pub impl Eq for GnssStatus_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssStatus_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssStatus_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssStatus_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssStatus_Callback with Eq::{equal, not_equal}

///|
pub extend GnssStatus_Callback with Hash::{hash_combine, hash}

///|
pub extend GnssStatus_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssStatus_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssStatus_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssStatus_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssStatus_Callback {
  fn as_gnss_status_callback(Self) -> GnssStatus_Callback
}

///|
pub impl IsGnssStatus_Callback for GnssStatus_Callback with fn as_gnss_status_callback(
  self,
) {
  self
}

///|
pub extend GnssStatus_Callback with IsGnssStatus_Callback::{
  as_gnss_status_callback,
}

///|
pub impl @JavaLang.IsObject for GnssStatus_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssStatus_Callback with @JavaLang.IsObject::{as_object}

///|
let m_gnss_status_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback#Callback()>
pub fn GnssStatus_Callback::new() -> GnssStatus_Callback {
  let made = m_gnss_status_callback__new.invoke_new_0()
  match made {
    Some(obj) => GnssStatus_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssStatus_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_gnss_status_callback__on_first_fix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Callback", b"onFirstFix", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback#onFirstFix(int)>
pub fn GnssStatus_Callback::on_first_fix(
  self : GnssStatus_Callback,
  ttff_millis : Int32,
) -> Unit {
  m_gnss_status_callback__on_first_fix.invoke_void_i32(self.0, ttff_millis)
}

///|
let m_gnss_status_callback__on_satellite_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Callback", b"onSatelliteStatusChanged", b"(Landroid/location/GnssStatus;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback#onSatelliteStatusChanged(android.location.GnssStatus)>
pub fn[T : IsGnssStatus] GnssStatus_Callback::on_satellite_status_changed(
  self : GnssStatus_Callback,
  status : T,
) -> Unit {
  m_gnss_status_callback__on_satellite_status_changed.invoke_void_obj(
    self.0,
    status.as_gnss_status().as_jobject(),
  )
}

///|
let m_gnss_status_callback__on_started : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Callback", b"onStarted", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback#onStarted()>
pub fn GnssStatus_Callback::on_started(self : GnssStatus_Callback) -> Unit {
  m_gnss_status_callback__on_started.invoke_void_0(self.0)
}

///|
let m_gnss_status_callback__on_stopped : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssStatus$Callback", b"onStopped", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GnssStatus.Callback#onStopped()>
pub fn GnssStatus_Callback::on_stopped(self : GnssStatus_Callback) -> Unit {
  m_gnss_status_callback__on_stopped.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssStatus_Callback::cast(
  obj : T,
) -> GnssStatus_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
