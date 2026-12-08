///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider>
/// java: android.location.LocationProvider
pub struct LocationProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LocationProvider with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LocationProvider with fn from_jobject(obj) {
  LocationProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for LocationProvider with fn static_class_name() {
  Some(b"android/location/LocationProvider")
}

///|
pub impl Eq for LocationProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LocationProvider with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LocationProvider with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LocationProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LocationProvider with Eq::{equal, not_equal}

///|
pub extend LocationProvider with Hash::{hash_combine, hash}

///|
pub extend LocationProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for LocationProvider with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LocationProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LocationProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsLocationProvider {
  fn as_location_provider(Self) -> LocationProvider
}

///|
pub impl IsLocationProvider for LocationProvider with fn as_location_provider(
  self,
) {
  self
}

///|
pub extend LocationProvider with IsLocationProvider::{as_location_provider}

///|
pub impl @JavaLang.IsObject for LocationProvider with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LocationProvider with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#AVAILABLE>
pub const LocationProvider_AVAILABLE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#OUT_OF_SERVICE>
pub const LocationProvider_OUT_OF_SERVICE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#TEMPORARILY_UNAVAILABLE>
pub const LocationProvider_TEMPORARILY_UNAVAILABLE : Int32 = 1

///|
let m_location_provider__accuracy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"getAccuracy", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#getAccuracy()>
pub fn LocationProvider::accuracy(self : LocationProvider) -> Int32 {
  let value = m_location_provider__accuracy.invoke_i32_0(self.0)
  value
}

///|
let m_location_provider__has_monetary_cost : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"hasMonetaryCost", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#hasMonetaryCost()>
pub fn LocationProvider::has_monetary_cost(self : LocationProvider) -> Bool {
  let value = m_location_provider__has_monetary_cost.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__meets_criteria : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"meetsCriteria", b"(Landroid/location/Criteria;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#meetsCriteria(android.location.Criteria)>
pub fn[T : IsCriteria] LocationProvider::meets_criteria(
  self : LocationProvider,
  criteria : T,
) -> Bool {
  let value = m_location_provider__meets_criteria.invoke_bool_obj(
    self.0,
    criteria.as_criteria().as_jobject(),
  )
  value
}

///|
let m_location_provider__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#getName()>
pub fn LocationProvider::name(self : LocationProvider) -> String? {
  let value = m_location_provider__name.invoke_string_0(self.0)
  value
}

///|
let m_location_provider__power_requirement : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"getPowerRequirement", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#getPowerRequirement()>
pub fn LocationProvider::power_requirement(self : LocationProvider) -> Int32 {
  let value = m_location_provider__power_requirement.invoke_i32_0(self.0)
  value
}

///|
let m_location_provider__requires_cell : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"requiresCell", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#requiresCell()>
pub fn LocationProvider::requires_cell(self : LocationProvider) -> Bool {
  let value = m_location_provider__requires_cell.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__requires_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"requiresNetwork", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#requiresNetwork()>
pub fn LocationProvider::requires_network(self : LocationProvider) -> Bool {
  let value = m_location_provider__requires_network.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__requires_satellite : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"requiresSatellite", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#requiresSatellite()>
pub fn LocationProvider::requires_satellite(self : LocationProvider) -> Bool {
  let value = m_location_provider__requires_satellite.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__supports_altitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"supportsAltitude", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#supportsAltitude()>
pub fn LocationProvider::supports_altitude(self : LocationProvider) -> Bool {
  let value = m_location_provider__supports_altitude.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__supports_bearing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"supportsBearing", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#supportsBearing()>
pub fn LocationProvider::supports_bearing(self : LocationProvider) -> Bool {
  let value = m_location_provider__supports_bearing.invoke_bool_0(self.0)
  value
}

///|
let m_location_provider__supports_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/location/LocationProvider", b"supportsSpeed", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/location/LocationProvider#supportsSpeed()>
pub fn LocationProvider::supports_speed(self : LocationProvider) -> Bool {
  let value = m_location_provider__supports_speed.invoke_bool_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LocationProvider::cast(
  obj : T,
) -> LocationProvider? {
  @JniRuntime.cast(obj.as_jobject())
}
