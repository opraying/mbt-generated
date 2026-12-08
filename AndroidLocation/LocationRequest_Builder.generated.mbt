///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder>
/// java: android.location.LocationRequest$Builder
pub struct LocationRequest_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocationRequest_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocationRequest_Builder with fn from_jobject(
  obj,
) {
  LocationRequest_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocationRequest_Builder with fn static_class_name() {
  Some(b"android/location/LocationRequest$Builder")
}

///|
pub impl Eq for LocationRequest_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocationRequest_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocationRequest_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocationRequest_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocationRequest_Builder with Eq::{equal, not_equal}

///|
pub extend LocationRequest_Builder with Hash::{hash_combine, hash}

///|
pub extend LocationRequest_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for LocationRequest_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocationRequest_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocationRequest_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocationRequest_Builder {
  fn as_location_request_builder(Self) -> LocationRequest_Builder
}

///|
pub impl IsLocationRequest_Builder for LocationRequest_Builder with fn as_location_request_builder(
  self,
) {
  self
}

///|
pub extend LocationRequest_Builder with IsLocationRequest_Builder::{
  as_location_request_builder,
}

///|
pub impl @JavaLang.IsObject for LocationRequest_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocationRequest_Builder with @JavaLang.IsObject::{as_object}

///|
let m_location_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"build", b"()Landroid/location/LocationRequest;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#build()>
pub fn LocationRequest_Builder::build(
  self : LocationRequest_Builder,
) -> LocationRequest raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::build_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__clear_min_update_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"clearMinUpdateIntervalMillis", b"()Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#clearMinUpdateIntervalMillis()>
pub fn LocationRequest_Builder::clear_min_update_interval_millis(
  self : LocationRequest_Builder,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__clear_min_update_interval_millis.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::clear_min_update_interval_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"<init>", b"(Landroid/location/LocationRequest;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#Builder(android.location.LocationRequest)>
pub fn[T : IsLocationRequest] LocationRequest_Builder::new(
  location_request : T,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_location_request_builder__new.invoke_new_obj(
    location_request.as_location_request().as_jobject(),
  )
  match made {
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LocationRequest_Builder::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__new_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"<init>", b"(J)V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#Builder(long)>
pub fn LocationRequest_Builder::new_long(
  interval_millis : Int64,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_request_builder__new_long.borrow_args(1)
  args.set_i64(0, interval_millis)
  let made = m_location_request_builder__new_long.invoke_new(args)
  m_location_request_builder__new_long.release_args()
  match made {
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn LocationRequest_Builder::new_long_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_duration_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setDurationMillis", b"(J)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setDurationMillis(long)>
pub fn LocationRequest_Builder::set_duration_millis(
  self : LocationRequest_Builder,
  duration_millis : Int64,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_duration_millis.invoke_obj_i64(
    self.0,
    duration_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_duration_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setIntervalMillis", b"(J)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setIntervalMillis(long)>
pub fn LocationRequest_Builder::set_interval_millis(
  self : LocationRequest_Builder,
  interval_millis : Int64,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_interval_millis.invoke_obj_i64(
    self.0,
    interval_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_interval_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_max_update_delay_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setMaxUpdateDelayMillis", b"(J)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setMaxUpdateDelayMillis(long)>
pub fn LocationRequest_Builder::set_max_update_delay_millis(
  self : LocationRequest_Builder,
  max_update_delay_millis : Int64,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_max_update_delay_millis.invoke_obj_i64(
    self.0,
    max_update_delay_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_max_update_delay_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_max_updates : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setMaxUpdates", b"(I)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setMaxUpdates(int)>
pub fn LocationRequest_Builder::set_max_updates(
  self : LocationRequest_Builder,
  max_updates : Int32,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_max_updates.invoke_obj_i32(
    self.0,
    max_updates,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_max_updates_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_min_update_distance_meters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setMinUpdateDistanceMeters", b"(F)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setMinUpdateDistanceMeters(float)>
pub fn LocationRequest_Builder::set_min_update_distance_meters(
  self : LocationRequest_Builder,
  min_update_distance_meters : Float,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_location_request_builder__set_min_update_distance_meters.borrow_args(
    1,
  )
  args.set_f32(0, min_update_distance_meters)
  let value = m_location_request_builder__set_min_update_distance_meters.invoke_obj(
    self.0,
    args,
  )
  m_location_request_builder__set_min_update_distance_meters.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_min_update_distance_meters_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_min_update_interval_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setMinUpdateIntervalMillis", b"(J)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setMinUpdateIntervalMillis(long)>
pub fn LocationRequest_Builder::set_min_update_interval_millis(
  self : LocationRequest_Builder,
  min_update_interval_millis : Int64,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_min_update_interval_millis.invoke_obj_i64(
    self.0,
    min_update_interval_millis,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_min_update_interval_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_location_request_builder__set_quality : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationRequest$Builder", b"setQuality", b"(I)Landroid/location/LocationRequest$Builder;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/location/LocationRequest.Builder#setQuality(int)>
pub fn LocationRequest_Builder::set_quality(
  self : LocationRequest_Builder,
  quality : Int32,
) -> LocationRequest_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_location_request_builder__set_quality.invoke_obj_i32(
    self.0,
    quality,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LocationRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LocationRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn LocationRequest_Builder::set_quality_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] LocationRequest_Builder::cast(
  obj : T,
) -> LocationRequest_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
