///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus.NmeaListener>
/// java: android.location.GpsStatus$NmeaListener
pub struct GpsStatus_NmeaListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GpsStatus_NmeaListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus_NmeaListener with fn from_jobject(
  obj,
) {
  GpsStatus_NmeaListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GpsStatus_NmeaListener with fn static_class_name() {
  Some(b"android/location/GpsStatus$NmeaListener")
}

///|
pub impl Eq for GpsStatus_NmeaListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GpsStatus_NmeaListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GpsStatus_NmeaListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GpsStatus_NmeaListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GpsStatus_NmeaListener with Eq::{equal, not_equal}

///|
pub extend GpsStatus_NmeaListener with Hash::{hash_combine, hash}

///|
pub extend GpsStatus_NmeaListener with Show::{output, to_string}

///|
pub impl @debug.Debug for GpsStatus_NmeaListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GpsStatus_NmeaListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GpsStatus_NmeaListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGpsStatus_NmeaListener {
  fn as_gps_status_nmea_listener(Self) -> GpsStatus_NmeaListener
}

///|
pub impl IsGpsStatus_NmeaListener for GpsStatus_NmeaListener with fn as_gps_status_nmea_listener(
  self,
) {
  self
}

///|
pub extend GpsStatus_NmeaListener with IsGpsStatus_NmeaListener::{
  as_gps_status_nmea_listener,
}

///|
pub impl @JavaLang.IsObject for GpsStatus_NmeaListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GpsStatus_NmeaListener with @JavaLang.IsObject::{as_object}

///|
let m_gps_status_nmea_listener__on_nmea_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GpsStatus$NmeaListener", b"onNmeaReceived", b"(JLjava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/GpsStatus.NmeaListener#onNmeaReceived(long,%20java.lang.String)>
pub fn GpsStatus_NmeaListener::on_nmea_received(
  self : GpsStatus_NmeaListener,
  arg0 : Int64,
  arg1 : String,
) -> Unit {
  let args = m_gps_status_nmea_listener__on_nmea_received.borrow_args(2)
  args.set_i64(0, arg0)
  args.set_string(1, arg1)
  m_gps_status_nmea_listener__on_nmea_received.invoke_void(self.0, args)
  args.drop_locals()
  m_gps_status_nmea_listener__on_nmea_received.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] GpsStatus_NmeaListener::cast(
  obj : T,
) -> GpsStatus_NmeaListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.GpsStatus$NmeaListener.onNmeaReceived`.
pub fn GpsStatus_NmeaListener::implement(
  on_nmea_received : (Int64, String?) -> Unit raise?,
) -> GpsStatus_NmeaListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/GpsStatus$NmeaListener"],
    (__sig, __args) => {
      if __sig == "onNmeaReceived(JLjava/lang/String;)V" && __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        let __a1 : String? = match __args[1] {
          None => None
          Some(obj) => Some(obj.as_string())
        }
        on_nmea_received(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  GpsStatus_NmeaListener::from_jobject(__proxy)
}
