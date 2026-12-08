///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder>
/// java: android.location.GnssMeasurementRequest$Builder
pub struct GnssMeasurementRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest_Builder with fn from_jobject(
  obj,
) {
  GnssMeasurementRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for GnssMeasurementRequest_Builder with fn static_class_name() {
  Some(b"android/location/GnssMeasurementRequest$Builder")
}

///|
pub impl Eq for GnssMeasurementRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for GnssMeasurementRequest_Builder with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for GnssMeasurementRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend GnssMeasurementRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend GnssMeasurementRequest_Builder with Eq::{equal, not_equal}

///|
pub extend GnssMeasurementRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend GnssMeasurementRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for GnssMeasurementRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "GnssMeasurementRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend GnssMeasurementRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsGnssMeasurementRequest_Builder {
  fn as_gnss_measurement_request_builder(Self) -> GnssMeasurementRequest_Builder
}

///|
pub impl IsGnssMeasurementRequest_Builder for GnssMeasurementRequest_Builder with fn as_gnss_measurement_request_builder(
  self,
) {
  self
}

///|
pub extend GnssMeasurementRequest_Builder with IsGnssMeasurementRequest_Builder::{
  as_gnss_measurement_request_builder,
}

///|
pub impl @JavaLang.IsObject for GnssMeasurementRequest_Builder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend GnssMeasurementRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_gnss_measurement_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest$Builder", b"build", b"()Landroid/location/GnssMeasurementRequest;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder#build()>
pub fn GnssMeasurementRequest_Builder::build(
  self : GnssMeasurementRequest_Builder,
) -> GnssMeasurementRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_gnss_measurement_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementRequest::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementRequest_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest$Builder", b"<init>", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder#Builder()>
pub fn GnssMeasurementRequest_Builder::new() -> GnssMeasurementRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_gnss_measurement_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => GnssMeasurementRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssMeasurementRequest_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request_builder__new_gnss_measurement_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest$Builder", b"<init>", b"(Landroid/location/GnssMeasurementRequest;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder#Builder(android.location.GnssMeasurementRequest)>
pub fn[T : IsGnssMeasurementRequest] GnssMeasurementRequest_Builder::new_gnss_measurement_request(
  request : T,
) -> GnssMeasurementRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_gnss_measurement_request_builder__new_gnss_measurement_request.invoke_new_obj(
    request.as_gnss_measurement_request().as_jobject(),
  )
  match made {
    Some(obj) => GnssMeasurementRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn GnssMeasurementRequest_Builder::new_gnss_measurement_request_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request_builder__set_full_tracking : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest$Builder", b"setFullTracking", b"(Z)Landroid/location/GnssMeasurementRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder#setFullTracking(boolean)>
pub fn GnssMeasurementRequest_Builder::set_full_tracking(
  self : GnssMeasurementRequest_Builder,
  value : Bool,
) -> GnssMeasurementRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_gnss_measurement_request_builder__set_full_tracking.borrow_args(
    1,
  )
  args.set_bool(0, value)
  let value = m_gnss_measurement_request_builder__set_full_tracking.invoke_obj(
    self.0,
    args,
  )
  m_gnss_measurement_request_builder__set_full_tracking.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementRequest_Builder::set_full_tracking_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_gnss_measurement_request_builder__set_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/GnssMeasurementRequest$Builder", b"setIntervalMillis", b"(I)Landroid/location/GnssMeasurementRequest$Builder;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/GnssMeasurementRequest.Builder#setIntervalMillis(int)>
pub fn GnssMeasurementRequest_Builder::set_interval_millis(
  self : GnssMeasurementRequest_Builder,
  value : Int32,
) -> GnssMeasurementRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_gnss_measurement_request_builder__set_interval_millis.invoke_obj_i32(
    self.0,
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      GnssMeasurementRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => GnssMeasurementRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn GnssMeasurementRequest_Builder::set_interval_millis_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] GnssMeasurementRequest_Builder::cast(
  obj : T,
) -> GnssMeasurementRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
