///|
/// A simple object for retrieving the results of a DHCP request.
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo>
/// java: android.net.DhcpInfo
pub struct DhcpInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DhcpInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DhcpInfo with fn from_jobject(obj) {
  DhcpInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for DhcpInfo with fn static_class_name() {
  Some(b"android/net/DhcpInfo")
}

///|
pub impl Eq for DhcpInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DhcpInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DhcpInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DhcpInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DhcpInfo with Eq::{equal, not_equal}

///|
pub extend DhcpInfo with Hash::{hash_combine, hash}

///|
pub extend DhcpInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for DhcpInfo with fn to_repr(self) {
  @debug.Repr::opaque_("DhcpInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend DhcpInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsDhcpInfo {
  fn as_dhcp_info(Self) -> DhcpInfo
}

///|
pub impl IsDhcpInfo for DhcpInfo with fn as_dhcp_info(self) {
  self
}

///|
pub extend DhcpInfo with IsDhcpInfo::{as_dhcp_info}

///|
pub impl @AndroidOs.IsParcelable for DhcpInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DhcpInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DhcpInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DhcpInfo with @JavaLang.IsObject::{as_object}

///|
let f_dhcp_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/DhcpInfo;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#CREATOR>
pub fn DhcpInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_dhcp_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn DhcpInfo::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_dhcp_info__dns1 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"dns1", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#dns1>
pub fn DhcpInfo::get_dns1(self : DhcpInfo) -> Int32 {
  f_dhcp_info__dns1.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_dns1(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__dns1.set_i32(self.0, value)
}

///|
let f_dhcp_info__dns2 : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"dns2", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#dns2>
pub fn DhcpInfo::get_dns2(self : DhcpInfo) -> Int32 {
  f_dhcp_info__dns2.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_dns2(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__dns2.set_i32(self.0, value)
}

///|
let f_dhcp_info__gateway : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"gateway", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#gateway>
pub fn DhcpInfo::get_gateway(self : DhcpInfo) -> Int32 {
  f_dhcp_info__gateway.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_gateway(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__gateway.set_i32(self.0, value)
}

///|
let f_dhcp_info__ip_address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"ipAddress", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#ipAddress>
pub fn DhcpInfo::get_ip_address(self : DhcpInfo) -> Int32 {
  f_dhcp_info__ip_address.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_ip_address(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__ip_address.set_i32(self.0, value)
}

///|
let f_dhcp_info__lease_duration : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"leaseDuration", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#leaseDuration>
pub fn DhcpInfo::get_lease_duration(self : DhcpInfo) -> Int32 {
  f_dhcp_info__lease_duration.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_lease_duration(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__lease_duration.set_i32(self.0, value)
}

///|
let f_dhcp_info__netmask : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"netmask", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#netmask>
pub fn DhcpInfo::get_netmask(self : DhcpInfo) -> Int32 {
  f_dhcp_info__netmask.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_netmask(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__netmask.set_i32(self.0, value)
}

///|
let f_dhcp_info__server_address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/DhcpInfo", b"serverAddress", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#serverAddress>
pub fn DhcpInfo::get_server_address(self : DhcpInfo) -> Int32 {
  f_dhcp_info__server_address.get_i32(self.0)
}

///|
pub fn DhcpInfo::set_server_address(self : DhcpInfo, value : Int32) -> Unit {
  f_dhcp_info__server_address.set_i32(self.0, value)
}

///|
let m_dhcp_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DhcpInfo", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#describeContents()>
pub fn DhcpInfo::describe_contents(self : DhcpInfo) -> Int32 {
  let value = m_dhcp_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_dhcp_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DhcpInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#DhcpInfo()>
pub fn DhcpInfo::new() -> DhcpInfo {
  let made = m_dhcp_info__new.invoke_new_0()
  match made {
    Some(obj) => DhcpInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      DhcpInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_dhcp_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DhcpInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#toString()>
pub fn DhcpInfo::to_string_(self : DhcpInfo) -> String? {
  let value = m_dhcp_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_dhcp_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/DhcpInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface
/// Docs: <https://developer.android.com/reference/android/net/DhcpInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DhcpInfo::write_to_parcel(
  self : DhcpInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_dhcp_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] DhcpInfo::cast(obj : T) -> DhcpInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
