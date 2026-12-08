///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder.GeocodeListener>
/// java: android.location.Geocoder$GeocodeListener
pub struct Geocoder_GeocodeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Geocoder_GeocodeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Geocoder_GeocodeListener with fn from_jobject(
  obj,
) {
  Geocoder_GeocodeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for Geocoder_GeocodeListener with fn static_class_name() {
  Some(b"android/location/Geocoder$GeocodeListener")
}

///|
pub impl Eq for Geocoder_GeocodeListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Geocoder_GeocodeListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Geocoder_GeocodeListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Geocoder_GeocodeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Geocoder_GeocodeListener with Eq::{equal, not_equal}

///|
pub extend Geocoder_GeocodeListener with Hash::{hash_combine, hash}

///|
pub extend Geocoder_GeocodeListener with Show::{output, to_string}

///|
pub impl @debug.Debug for Geocoder_GeocodeListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Geocoder_GeocodeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Geocoder_GeocodeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeocoder_GeocodeListener {
  fn as_geocoder_geocode_listener(Self) -> Geocoder_GeocodeListener
}

///|
pub impl IsGeocoder_GeocodeListener for Geocoder_GeocodeListener with fn as_geocoder_geocode_listener(
  self,
) {
  self
}

///|
pub extend Geocoder_GeocodeListener with IsGeocoder_GeocodeListener::{
  as_geocoder_geocode_listener,
}

///|
pub impl @JavaLang.IsObject for Geocoder_GeocodeListener with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Geocoder_GeocodeListener with @JavaLang.IsObject::{as_object}

///|
let m_geocoder_geocode_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder$GeocodeListener", b"onError", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder.GeocodeListener#onError(java.lang.String)>
pub fn Geocoder_GeocodeListener::on_error(
  self : Geocoder_GeocodeListener,
  error_message : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_geocoder_geocode_listener__on_error.borrow_args(1)
  args.set_string_opt(0, error_message)
  m_geocoder_geocode_listener__on_error.invoke_void(self.0, args)
  args.drop_locals()
  m_geocoder_geocode_listener__on_error.release_args()
}

///|
pub fn Geocoder_GeocodeListener::on_error_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_geocoder_geocode_listener__on_geocode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder$GeocodeListener", b"onGeocode", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroid/location/Address;>;)V
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder.GeocodeListener#onGeocode(java.util.List)>
pub fn[T : @JavaUtil.IsList] Geocoder_GeocodeListener::on_geocode(
  self : Geocoder_GeocodeListener,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_geocoder_geocode_listener__on_geocode.invoke_void_obj(
    self.0,
    arg0.as_list().as_jobject(),
  )
}

///|
pub fn Geocoder_GeocodeListener::on_geocode_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Geocoder_GeocodeListener::cast(
  obj : T,
) -> Geocoder_GeocodeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.location.Geocoder$GeocodeListener.onGeocode`.
pub fn Geocoder_GeocodeListener::implement(
  on_geocode : (@JavaUtil.List[@JniRuntime.JObject]) -> Unit raise?,
) -> Geocoder_GeocodeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/location/Geocoder$GeocodeListener"],
    (__sig, __args) => {
      if __sig == "onGeocode(Ljava/util/List;)V" && __args.length() >= 1 {
        let __a0 : @JavaUtil.List[@JniRuntime.JObject] = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaUtil.List::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaUtil.List::from_jobject(obj)
        }
        on_geocode(__a0)
        None
      } else {
        None
      }
    },
  )
  Geocoder_GeocodeListener::from_jobject(__proxy)
}
