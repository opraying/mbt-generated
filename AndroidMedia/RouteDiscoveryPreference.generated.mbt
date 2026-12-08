///|
/// A media route discovery preference describing the features of routes that media router would like to discover and whether to perform active scanning.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference>
/// java: android.media.RouteDiscoveryPreference
pub struct RouteDiscoveryPreference(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference with fn from_jobject(
  obj,
) {
  RouteDiscoveryPreference(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteDiscoveryPreference with fn static_class_name() {
  Some(b"android/media/RouteDiscoveryPreference")
}

///|
pub impl Eq for RouteDiscoveryPreference with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteDiscoveryPreference with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteDiscoveryPreference with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteDiscoveryPreference with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteDiscoveryPreference with Eq::{equal, not_equal}

///|
pub extend RouteDiscoveryPreference with Hash::{hash_combine, hash}

///|
pub extend RouteDiscoveryPreference with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteDiscoveryPreference with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RouteDiscoveryPreference",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RouteDiscoveryPreference with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteDiscoveryPreference {
  fn as_route_discovery_preference(Self) -> RouteDiscoveryPreference
}

///|
pub impl IsRouteDiscoveryPreference for RouteDiscoveryPreference with fn as_route_discovery_preference(
  self,
) {
  self
}

///|
pub extend RouteDiscoveryPreference with IsRouteDiscoveryPreference::{
  as_route_discovery_preference,
}

///|
pub impl @AndroidOs.IsParcelable for RouteDiscoveryPreference with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RouteDiscoveryPreference with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for RouteDiscoveryPreference with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteDiscoveryPreference with @JavaLang.IsObject::{as_object}

///|
let f_route_discovery_preference__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/RouteDiscoveryPreference", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/RouteDiscoveryPreference;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#CREATOR>
pub fn RouteDiscoveryPreference::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_route_discovery_preference__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn RouteDiscoveryPreference::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#describeContents()>
pub fn RouteDiscoveryPreference::describe_contents(
  self : RouteDiscoveryPreference,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RouteDiscoveryPreference::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RouteDiscoveryPreference::equals(
  self : RouteDiscoveryPreference,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn RouteDiscoveryPreference::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#hashCode()>
pub fn RouteDiscoveryPreference::hash_code(
  self : RouteDiscoveryPreference,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteDiscoveryPreference::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__preferred_features : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"getPreferredFeatures", b"()Ljava/util/List;",
  false,
)

///|
/// Gets the features of routes that media router would like to discover.
/// signature: ()Ljava/util/List<Ljava/lang/String;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#getPreferredFeatures()>
pub fn RouteDiscoveryPreference::preferred_features(
  self : RouteDiscoveryPreference,
) -> @JavaUtil.List[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__preferred_features.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn RouteDiscoveryPreference::preferred_features_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__should_perform_active_scan : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"shouldPerformActiveScan", b"()Z",
  false,
)

///|
/// Gets whether active scanning should be performed.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#shouldPerformActiveScan()>
pub fn RouteDiscoveryPreference::should_perform_active_scan(
  self : RouteDiscoveryPreference,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__should_perform_active_scan.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn RouteDiscoveryPreference::should_perform_active_scan_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#toString()>
pub fn RouteDiscoveryPreference::to_string_(
  self : RouteDiscoveryPreference,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_route_discovery_preference__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn RouteDiscoveryPreference::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_route_discovery_preference__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/RouteDiscoveryPreference", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/RouteDiscoveryPreference#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RouteDiscoveryPreference::write_to_parcel(
  self : RouteDiscoveryPreference,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_route_discovery_preference__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn RouteDiscoveryPreference::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteDiscoveryPreference::cast(
  obj : T,
) -> RouteDiscoveryPreference? {
  @JniRuntime.cast(obj.as_jobject())
}
