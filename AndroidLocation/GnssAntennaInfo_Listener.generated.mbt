///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Listener>
/// java: android.location.GnssAntennaInfo$Listener
pub struct GnssAntennaInfo_Listener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Listener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Listener with fn from_jobject(
  obj,
) {
  GnssAntennaInfo_Listener(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssAntennaInfo_Listener with fn static_class_name() {
  Some(b"android/location/GnssAntennaInfo$Listener")
}

///|
pub impl Eq for GnssAntennaInfo_Listener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssAntennaInfo_Listener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssAntennaInfo_Listener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssAntennaInfo_Listener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssAntennaInfo_Listener with Eq::{equal, not_equal}

///|
pub extend GnssAntennaInfo_Listener with Hash::{hash_combine, hash}

///|
pub extend GnssAntennaInfo_Listener with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssAntennaInfo_Listener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssAntennaInfo_Listener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssAntennaInfo_Listener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssAntennaInfo_Listener {
  fn as_gnss_antenna_info_listener(Self) -> GnssAntennaInfo_Listener
}

///|
pub impl IsGnssAntennaInfo_Listener for GnssAntennaInfo_Listener with fn as_gnss_antenna_info_listener(
  self,
) {
  self
}

///|
pub extend GnssAntennaInfo_Listener with IsGnssAntennaInfo_Listener::{
  as_gnss_antenna_info_listener,
}

///|
pub impl @JavaLang.IsObject for GnssAntennaInfo_Listener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssAntennaInfo_Listener with @JavaLang.IsObject::{as_object}

///|
let m_gnss_antenna_info_listener__on_gnss_antenna_info_received : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssAntennaInfo$Listener", b"onGnssAntennaInfoReceived", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/location/GnssAntennaInfo;>;)V
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssAntennaInfo.Listener#onGnssAntennaInfoReceived(java.util.List)>
pub fn[T : @JavaUtil.IsList] GnssAntennaInfo_Listener::on_gnss_antenna_info_received(
  self : GnssAntennaInfo_Listener,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_gnss_antenna_info_listener__on_gnss_antenna_info_received.invoke_void_obj(
    self.0,
    arg0.as_list().as_jobject(),
  )
}

///|
pub fn GnssAntennaInfo_Listener::on_gnss_antenna_info_received_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssAntennaInfo_Listener::cast(
  obj : T,
) -> GnssAntennaInfo_Listener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.GnssAntennaInfo$Listener.onGnssAntennaInfoReceived`.
pub fn GnssAntennaInfo_Listener::implement(
  on_gnss_antenna_info_received : (@JavaUtil.List[@JniRuntime.JObject]) -> Unit raise?,
) -> GnssAntennaInfo_Listener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/GnssAntennaInfo$Listener"],
    (__sig, __args) => {
      if __sig == "onGnssAntennaInfoReceived(Ljava/util/List;)V" &&
        __args.length() >= 1 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        on_gnss_antenna_info_received(__a0)
        None
      } else {
        None
      }
    },
  )
  GnssAntennaInfo_Listener::from_jobject(__proxy)
}
