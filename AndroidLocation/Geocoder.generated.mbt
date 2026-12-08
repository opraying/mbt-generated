///|
/// Docs: <https://developer.android.com/reference/android/location/Geocoder>
/// java: android.location.Geocoder
pub struct Geocoder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Geocoder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Geocoder with fn from_jobject(obj) {
  Geocoder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Geocoder with fn static_class_name() {
  Some(b"android/location/Geocoder")
}

///|
pub impl Eq for Geocoder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Geocoder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Geocoder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Geocoder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Geocoder with Eq::{equal, not_equal}

///|
pub extend Geocoder with Hash::{hash_combine, hash}

///|
pub extend Geocoder with Show::{output, to_string}

///|
pub impl @debug.Debug for Geocoder with fn to_repr(self) {
  @debug.Repr::opaque_("Geocoder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Geocoder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGeocoder {
  fn as_geocoder(Self) -> Geocoder
}

///|
pub impl IsGeocoder for Geocoder with fn as_geocoder(self) {
  self
}

///|
pub extend Geocoder with IsGeocoder::{as_geocoder}

///|
pub impl @JavaLang.IsObject for Geocoder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Geocoder with @JavaLang.IsObject::{as_object}

///|
let m_geocoder__get_from_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocation", b"(DDI)Ljava/util/List;", false,
)

///|
/// signature: (DDI)Ljava/util/List<Landroid/location/Address;>;
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocation(double,%20double,%20int)>
pub fn Geocoder::get_from_location(
  self : Geocoder,
  latitude : Double,
  longitude : Double,
  max_results : Int32,
) -> @JavaUtil.List[Address]? raise @JniRuntime.JniError {
  let args = m_geocoder__get_from_location.borrow_args(3)
  args.set_f64(0, latitude)
  args.set_f64(1, longitude)
  args.set_i32(2, max_results)
  let value = m_geocoder__get_from_location.invoke_obj(self.0, args)
  m_geocoder__get_from_location.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_geocoder__get_from_location_geocode_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocation", b"(DDILandroid/location/Geocoder$GeocodeListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocation(double,%20double,%20int,%20android.location.Geocoder.GeocodeListener)>
pub fn[T : IsGeocoder_GeocodeListener] Geocoder::get_from_location_geocode_listener(
  self : Geocoder,
  latitude : Double,
  longitude : Double,
  max_results : Int32,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_geocoder__get_from_location_geocode_listener.borrow_args(4)
  args.set_f64(0, latitude)
  args.set_f64(1, longitude)
  args.set_i32(2, max_results)
  let held3 = listener.as_geocoder_geocode_listener().as_jobject()
  args.set_obj(3, held3)
  m_geocoder__get_from_location_geocode_listener.invoke_void(self.0, args)
  m_geocoder__get_from_location_geocode_listener.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn Geocoder::get_from_location_geocode_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_geocoder__get_from_location_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocationName", b"(Ljava/lang/String;I)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;I)Ljava/util/List<Landroid/location/Address;>;
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocationName(java.lang.String,%20int)>
pub fn Geocoder::get_from_location_name(
  self : Geocoder,
  location_name : String,
  max_results : Int32,
) -> @JavaUtil.List[Address]? raise @JniRuntime.JniError {
  let args = m_geocoder__get_from_location_name.borrow_args(2)
  args.set_string(0, location_name)
  args.set_i32(1, max_results)
  let value = m_geocoder__get_from_location_name.invoke_obj(self.0, args)
  args.drop_locals()
  m_geocoder__get_from_location_name.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_geocoder__get_from_location_name_double_double_double_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocationName", b"(Ljava/lang/String;IDDDD)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/lang/String;IDDDD)Ljava/util/List<Landroid/location/Address;>;
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocationName(java.lang.String,%20int,%20double,%20double,%20double,%20double)>
pub fn Geocoder::get_from_location_name_double_double_double_double(
  self : Geocoder,
  location_name : String,
  max_results : Int32,
  lower_left_latitude : Double,
  lower_left_longitude : Double,
  upper_right_latitude : Double,
  upper_right_longitude : Double,
) -> @JavaUtil.List[Address]? raise @JniRuntime.JniError {
  let args = m_geocoder__get_from_location_name_double_double_double_double.borrow_args(
    6,
  )
  args.set_string(0, location_name)
  args.set_i32(1, max_results)
  args.set_f64(2, lower_left_latitude)
  args.set_f64(3, lower_left_longitude)
  args.set_f64(4, upper_right_latitude)
  args.set_f64(5, upper_right_longitude)
  let value = m_geocoder__get_from_location_name_double_double_double_double.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_geocoder__get_from_location_name_double_double_double_double.release_args()
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_geocoder__get_from_location_name_double_double_double_double_geocode_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocationName", b"(Ljava/lang/String;IDDDDLandroid/location/Geocoder$GeocodeListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocationName(java.lang.String,%20int,%20double,%20double,%20double,%20double,%20android.location.Geocoder.GeocodeListener)>
pub fn[T : IsGeocoder_GeocodeListener] Geocoder::get_from_location_name_double_double_double_double_geocode_listener(
  self : Geocoder,
  location_name : String,
  max_results : Int32,
  lower_left_latitude : Double,
  lower_left_longitude : Double,
  upper_right_latitude : Double,
  upper_right_longitude : Double,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_geocoder__get_from_location_name_double_double_double_double_geocode_listener.borrow_args(
    7,
  )
  args.set_string(0, location_name)
  args.set_i32(1, max_results)
  args.set_f64(2, lower_left_latitude)
  args.set_f64(3, lower_left_longitude)
  args.set_f64(4, upper_right_latitude)
  args.set_f64(5, upper_right_longitude)
  let held6 = listener.as_geocoder_geocode_listener().as_jobject()
  args.set_obj(6, held6)
  m_geocoder__get_from_location_name_double_double_double_double_geocode_listener.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_geocoder__get_from_location_name_double_double_double_double_geocode_listener.release_args()
  @JniRuntime.keepalive(held6)
}

///|
pub fn Geocoder::get_from_location_name_double_double_double_double_geocode_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_geocoder__get_from_location_name_geocode_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"getFromLocationName", b"(Ljava/lang/String;ILandroid/location/Geocoder$GeocodeListener;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#getFromLocationName(java.lang.String,%20int,%20android.location.Geocoder.GeocodeListener)>
pub fn[T : IsGeocoder_GeocodeListener] Geocoder::get_from_location_name_geocode_listener(
  self : Geocoder,
  location_name : String,
  max_results : Int32,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_geocoder__get_from_location_name_geocode_listener.borrow_args(3)
  args.set_string(0, location_name)
  args.set_i32(1, max_results)
  let held2 = listener.as_geocoder_geocode_listener().as_jobject()
  args.set_obj(2, held2)
  m_geocoder__get_from_location_name_geocode_listener.invoke_void(self.0, args)
  args.drop_locals()
  m_geocoder__get_from_location_name_geocode_listener.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn Geocoder::get_from_location_name_geocode_listener_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_geocoder__is_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"isPresent", b"()Z", true,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#isPresent()>
pub fn Geocoder::is_present() -> Bool {
  let value = m_geocoder__is_present.invoke_static_bool_0()
  value
}

///|
let m_geocoder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#Geocoder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] Geocoder::new(context : T) -> Geocoder {
  let made = m_geocoder__new.invoke_new_obj(context.as_context().as_jobject())
  match made {
    Some(obj) => Geocoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Geocoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_geocoder__new_locale : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/Geocoder", b"<init>", b"(Landroid/content/Context;Ljava/util/Locale;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/Geocoder#Geocoder(android.content.Context,%20java.util.Locale)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @JavaUtil.IsLocale] Geocoder::new_locale(
  context : T0,
  locale : T1,
) -> Geocoder {
  let args = m_geocoder__new_locale.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = locale.as_locale().as_jobject()
  args.set_obj(1, held1)
  let made = m_geocoder__new_locale.invoke_new(args)
  m_geocoder__new_locale.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Geocoder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Geocoder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Geocoder::cast(obj : T) -> Geocoder? {
  @JniRuntime.cast(obj.as_jobject())
}
