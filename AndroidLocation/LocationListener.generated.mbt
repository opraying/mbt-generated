///|
/// Docs: <https://developer.android.com/reference/android/location/LocationListener>
/// java: android.location.LocationListener
pub struct LocationListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocationListener with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocationListener with fn from_jobject(obj) {
  LocationListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocationListener with fn static_class_name() {
  Some(b"android/location/LocationListener")
}

///|
pub impl Eq for LocationListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocationListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocationListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocationListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocationListener with Eq::{equal, not_equal}

///|
pub extend LocationListener with Hash::{hash_combine, hash}

///|
pub extend LocationListener with Show::{output, to_string}

///|
pub impl @debug.Debug for LocationListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocationListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocationListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocationListener {
  fn as_location_listener(Self) -> LocationListener
}

///|
pub impl IsLocationListener for LocationListener with fn as_location_listener(
  self,
) {
  self
}

///|
pub extend LocationListener with IsLocationListener::{as_location_listener}

///|
pub impl @JavaLang.IsObject for LocationListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocationListener with @JavaLang.IsObject::{as_object}

///|
let m_location_listener__on_flush_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onFlushComplete", b"(I)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onFlushComplete(int)>
pub fn LocationListener::on_flush_complete(
  self : LocationListener,
  request_code : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_location_listener__on_flush_complete.invoke_void_i32(self.0, request_code)
}

///|
pub fn LocationListener::on_flush_complete_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_listener__on_location_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onLocationChanged", b"(Landroid/location/Location;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onLocationChanged(android.location.Location)>
pub fn[T : IsLocation] LocationListener::on_location_changed(
  self : LocationListener,
  arg0 : T,
) -> Unit {
  m_location_listener__on_location_changed.invoke_void_obj(
    self.0,
    arg0.as_location().as_jobject(),
  )
}

///|
let m_location_listener__on_location_changed_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onLocationChanged", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/location/Location;>;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onLocationChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] LocationListener::on_location_changed_list(
  self : LocationListener,
  locations : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_location_listener__on_location_changed_list.invoke_void_obj(
    self.0,
    locations.as_list().as_jobject(),
  )
}

///|
pub fn LocationListener::on_location_changed_list_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_listener__on_provider_disabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onProviderDisabled", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onProviderDisabled(java.lang.String)>
pub fn LocationListener::on_provider_disabled(
  self : LocationListener,
  provider : String,
) -> Unit {
  let args = m_location_listener__on_provider_disabled.borrow_args(1)
  args.set_string(0, provider)
  m_location_listener__on_provider_disabled.invoke_void(self.0, args)
  args.drop_locals()
  m_location_listener__on_provider_disabled.release_args()
}

///|
let m_location_listener__on_provider_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onProviderEnabled", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onProviderEnabled(java.lang.String)>
pub fn LocationListener::on_provider_enabled(
  self : LocationListener,
  provider : String,
) -> Unit {
  let args = m_location_listener__on_provider_enabled.borrow_args(1)
  args.set_string(0, provider)
  m_location_listener__on_provider_enabled.invoke_void(self.0, args)
  args.drop_locals()
  m_location_listener__on_provider_enabled.release_args()
}

///|
let m_location_listener__on_status_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationListener", b"onStatusChanged", b"(Ljava/lang/String;ILandroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationListener#onStatusChanged(java.lang.String,%20int,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] LocationListener::on_status_changed(
  self : LocationListener,
  provider : String,
  status : Int32,
  extras : T,
) -> Unit {
  let args = m_location_listener__on_status_changed.borrow_args(3)
  args.set_string(0, provider)
  args.set_i32(1, status)
  let held2 = extras.as_bundle().as_jobject()
  args.set_obj(2, held2)
  m_location_listener__on_status_changed.invoke_void(self.0, args)
  args.drop_locals()
  m_location_listener__on_status_changed.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocationListener::cast(
  obj : T,
) -> LocationListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.LocationListener.onLocationChanged`.
pub fn LocationListener::implement(
  on_location_changed : (Location) -> Unit raise?,
) -> LocationListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/LocationListener"],
    (__sig, __args) => {
      if __sig == "onLocationChanged(Landroid/location/Location;)V" &&
        __args.length() >= 1 {
        let __a0 : Location = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            Location::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => Location::from_jobject(obj)
        }
        on_location_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  LocationListener::from_jobject(__proxy)
}
