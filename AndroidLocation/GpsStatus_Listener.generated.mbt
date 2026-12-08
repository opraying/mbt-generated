///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus.Listener>
/// java: android.location.GpsStatus$Listener
pub struct GpsStatus_Listener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GpsStatus_Listener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus_Listener with fn from_jobject(obj) {
  GpsStatus_Listener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus_Listener with fn static_class_name() {
  Some(b"android/location/GpsStatus$Listener")
}

///|
pub impl Eq for GpsStatus_Listener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GpsStatus_Listener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GpsStatus_Listener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GpsStatus_Listener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GpsStatus_Listener with Eq::{equal, not_equal}

///|
pub extend GpsStatus_Listener with Hash::{hash_combine, hash}

///|
pub extend GpsStatus_Listener with Show::{output, to_string}

///|
pub impl @debug.Debug for GpsStatus_Listener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GpsStatus_Listener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GpsStatus_Listener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGpsStatus_Listener {
  fn as_gps_status_listener(Self) -> GpsStatus_Listener
}

///|
pub impl IsGpsStatus_Listener for GpsStatus_Listener with fn as_gps_status_listener(
  self,
) {
  self
}

///|
pub extend GpsStatus_Listener with IsGpsStatus_Listener::{
  as_gps_status_listener,
}

///|
pub impl @JavaLang.IsObject for GpsStatus_Listener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GpsStatus_Listener with @JavaLang.IsObject::{as_object}

///|
let m_gps_status_listener__on_gps_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus$Listener", b"onGpsStatusChanged", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus.Listener#onGpsStatusChanged(int)>
pub fn GpsStatus_Listener::on_gps_status_changed(
  self : GpsStatus_Listener,
  arg0 : Int32,
) -> Unit {
  m_gps_status_listener__on_gps_status_changed.invoke_void_i32(self.0, arg0)
}

///|
pub fn[T : @JniRuntime.JavaObject] GpsStatus_Listener::cast(
  obj : T,
) -> GpsStatus_Listener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.GpsStatus$Listener.onGpsStatusChanged`.
pub fn GpsStatus_Listener::implement(
  on_gps_status_changed : (Int32) -> Unit raise?,
) -> GpsStatus_Listener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/GpsStatus$Listener"],
    (__sig, __args) => {
      if __sig == "onGpsStatusChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_gps_status_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  GpsStatus_Listener::from_jobject(__proxy)
}
