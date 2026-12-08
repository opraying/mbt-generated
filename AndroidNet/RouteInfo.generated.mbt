///|
/// Represents a network route.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo>
/// java: android.net.RouteInfo
pub struct RouteInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RouteInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RouteInfo with fn from_jobject(obj) {
  RouteInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for RouteInfo with fn static_class_name() {
  Some(b"android/net/RouteInfo")
}

///|
pub impl Eq for RouteInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RouteInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RouteInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RouteInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RouteInfo with Eq::{equal, not_equal}

///|
pub extend RouteInfo with Hash::{hash_combine, hash}

///|
pub extend RouteInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for RouteInfo with fn to_repr(self) {
  @debug.Repr::opaque_("RouteInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend RouteInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsRouteInfo {
  fn as_route_info(Self) -> RouteInfo
}

///|
pub impl IsRouteInfo for RouteInfo with fn as_route_info(self) {
  self
}

///|
pub extend RouteInfo with IsRouteInfo::{as_route_info}

///|
pub impl @AndroidOs.IsParcelable for RouteInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend RouteInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for RouteInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RouteInfo with @JavaLang.IsObject::{as_object}

///|
let f_route_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/RouteInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/RouteInfo;>;
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#CREATOR>
pub fn RouteInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_route_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#RTN_THROW>
pub const RouteInfo_RTN_THROW : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#RTN_UNICAST>
pub const RouteInfo_RTN_UNICAST : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#RTN_UNREACHABLE>
pub const RouteInfo_RTN_UNREACHABLE : Int32 = 7

///|
let m_route_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#describeContents()>
pub fn RouteInfo::describe_contents(self : RouteInfo) -> Int32 {
  let value = m_route_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_route_info__destination : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"getDestination", b"()Landroid/net/IpPrefix;", false,
)

///|
/// Retrieves the destination address and prefix length in the form of an `IpPrefix`.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#getDestination()>
pub fn RouteInfo::destination(self : RouteInfo) -> IpPrefix {
  let value = m_route_info__destination.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IpPrefix::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpPrefix::from_jobject(obj)
  }
}

///|
let m_route_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this RouteInfo object against the specified object and indicates if they are equal.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] RouteInfo::equals(
  self : RouteInfo,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_route_info__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_route_info__gateway : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"getGateway", b"()Ljava/net/InetAddress;", false,
)

///|
/// Retrieves the gateway or next hop `InetAddress` for this route.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#getGateway()>
pub fn RouteInfo::gateway(self : RouteInfo) -> @JavaNet.InetAddress? {
  let value = m_route_info__gateway.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.InetAddress::from_jobject(obj))
  }
}

///|
let m_route_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"getType", b"()I", false,
)

///|
/// Retrieves the type of this route.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#getType()>
pub fn RouteInfo::get_type(
  self : RouteInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_route_info__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn RouteInfo::get_type_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_route_info__has_gateway : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"hasGateway", b"()Z", false,
)

///|
/// Indicates if this route has a next hop (`true`) or is directly-connected (`false`).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#hasGateway()>
pub fn RouteInfo::has_gateway(
  self : RouteInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_route_info__has_gateway.invoke_bool_0(self.0)
  value
}

///|
pub fn RouteInfo::has_gateway_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_route_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"hashCode", b"()I", false,
)

///|
/// Returns a hashcode for this RouteInfo object.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#hashCode()>
pub fn RouteInfo::hash_code(self : RouteInfo) -> Int32 {
  let value = m_route_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_route_info__interface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"getInterface", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the interface used for this route if specified, else `null`.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#getInterface()>
pub fn RouteInfo::interface(self : RouteInfo) -> String? {
  let value = m_route_info__interface.invoke_string_0(self.0)
  value
}

///|
let m_route_info__is_default_route : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"isDefaultRoute", b"()Z", false,
)

///|
/// Indicates if this route is a default route (ie, has no destination specified).
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#isDefaultRoute()>
pub fn RouteInfo::is_default_route(self : RouteInfo) -> Bool {
  let value = m_route_info__is_default_route.invoke_bool_0(self.0)
  value
}

///|
let m_route_info__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"matches", b"(Ljava/net/InetAddress;)Z", false,
)

///|
/// Determines whether the destination and prefix of this route includes the specified address.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#matches(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] RouteInfo::matches(
  self : RouteInfo,
  destination : T,
) -> Bool {
  let value = m_route_info__matches.invoke_bool_obj(
    self.0,
    destination.as_inet_address().as_jobject(),
  )
  value
}

///|
let m_route_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a human-readable description of this object.
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#toString()>
pub fn RouteInfo::to_string_(self : RouteInfo) -> String? {
  let value = m_route_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_route_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/RouteInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/RouteInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] RouteInfo::write_to_parcel(
  self : RouteInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_route_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] RouteInfo::cast(obj : T) -> RouteInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
