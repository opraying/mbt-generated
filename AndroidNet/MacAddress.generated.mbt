///|
/// Representation of a MAC address.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress>
/// java: android.net.MacAddress
pub struct MacAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MacAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MacAddress with fn from_jobject(obj) {
  MacAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for MacAddress with fn static_class_name() {
  Some(b"android/net/MacAddress")
}

///|
pub impl Eq for MacAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MacAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MacAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MacAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MacAddress with Eq::{equal, not_equal}

///|
pub extend MacAddress with Hash::{hash_combine, hash}

///|
pub extend MacAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for MacAddress with fn to_repr(self) {
  @debug.Repr::opaque_("MacAddress", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MacAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsMacAddress {
  fn as_mac_address(Self) -> MacAddress
}

///|
pub impl IsMacAddress for MacAddress with fn as_mac_address(self) {
  self
}

///|
pub extend MacAddress with IsMacAddress::{as_mac_address}

///|
pub impl @AndroidOs.IsParcelable for MacAddress with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend MacAddress with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for MacAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MacAddress with @JavaLang.IsObject::{as_object}

///|
let f_mac_address__broadcast_address : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/MacAddress", b"BROADCAST_ADDRESS", b"Landroid/net/MacAddress;", true,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#BROADCAST_ADDRESS>
pub fn MacAddress::get_broadcast_address() -> MacAddress? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_mac_address__broadcast_address.get_static_obj() {
    None => None
    Some(obj) => Some(MacAddress::from_jobject(obj))
  }
}

///|
pub fn MacAddress::broadcast_address_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let f_mac_address__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/MacAddress", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/MacAddress;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#CREATOR>
pub fn MacAddress::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  match f_mac_address__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn MacAddress::creator_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#TYPE_BROADCAST>
pub const MacAddress_TYPE_BROADCAST : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#TYPE_MULTICAST>
pub const MacAddress_TYPE_MULTICAST : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#TYPE_UNICAST>
pub const MacAddress_TYPE_UNICAST : Int32 = 1

///|
let m_mac_address__address_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"getAddressType", b"()I", false,
)

///|
/// Returns the type of this address.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#getAddressType()>
pub fn MacAddress::address_type(
  self : MacAddress,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__address_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MacAddress::address_type_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"describeContents", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#describeContents()>
pub fn MacAddress::describe_contents(
  self : MacAddress,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn MacAddress::describe_contents_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MacAddress::equals(
  self : MacAddress,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_mac_address__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn MacAddress::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__from_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"fromBytes", b"([B)Landroid/net/MacAddress;", true,
)

///|
/// Creates a MacAddress from the given byte array representation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#fromBytes(byte[])>
pub fn MacAddress::from_bytes(
  addr : @JniRuntime.JByteArray,
) -> MacAddress raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__from_bytes.invoke_static_obj_obj(addr.as_jobject())
  match value {
    None => {
      @JniRuntime.abort_null()
      MacAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MacAddress::from_jobject(obj)
  }
}

///|
pub fn MacAddress::from_bytes_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__from_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"fromString", b"(Ljava/lang/String;)Landroid/net/MacAddress;",
  true,
)

///|
/// Creates a MacAddress from the given String representation.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#fromString(java.lang.String)>
pub fn MacAddress::from_string(
  addr : String,
) -> MacAddress raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_mac_address__from_string.borrow_args(1)
  args.set_string(0, addr)
  let value = m_mac_address__from_string.invoke_static_obj(args)
  args.drop_locals()
  m_mac_address__from_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      MacAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MacAddress::from_jobject(obj)
  }
}

///|
pub fn MacAddress::from_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"hashCode", b"()I", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#hashCode()>
pub fn MacAddress::hash_code(
  self : MacAddress,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MacAddress::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__is_locally_assigned : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"isLocallyAssigned", b"()Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#isLocallyAssigned()>
pub fn MacAddress::is_locally_assigned(
  self : MacAddress,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__is_locally_assigned.invoke_bool_0(self.0)
  value
}

///|
pub fn MacAddress::is_locally_assigned_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__link_local_ipv6from_eui48mac : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"getLinkLocalIpv6FromEui48Mac", b"()Ljava/net/Inet6Address;",
  false,
)

///|
/// Create a link-local Inet6Address from the MAC address.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#getLinkLocalIpv6FromEui48Mac()>
pub fn MacAddress::link_local_ipv6from_eui48mac(
  self : MacAddress,
) -> @JavaNet.Inet6Address? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_mac_address__link_local_ipv6from_eui48mac.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.Inet6Address::from_jobject(obj))
  }
}

///|
pub fn MacAddress::link_local_ipv6from_eui48mac_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_mac_address__matches : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"matches", b"(Landroid/net/MacAddress;Landroid/net/MacAddress;)Z",
  false,
)

///|
/// Checks if this MAC Address matches the provided range.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#matches(android.net.MacAddress,%20android.net.MacAddress)>
pub fn[T0 : IsMacAddress, T1 : IsMacAddress] MacAddress::matches(
  self : MacAddress,
  base_address : T0,
  mask : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_mac_address__matches.borrow_args(2)
  let held0 = base_address.as_mac_address().as_jobject()
  args.set_obj(0, held0)
  let held1 = mask.as_mac_address().as_jobject()
  args.set_obj(1, held1)
  let value = m_mac_address__matches.invoke_bool(self.0, args)
  m_mac_address__matches.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn MacAddress::matches_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_mac_address__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"toByteArray", b"()[B", false,
)

///|
/// Convert this MacAddress to a byte array.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#toByteArray()>
pub fn MacAddress::to_byte_array(
  self : MacAddress,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__to_byte_array.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn MacAddress::to_byte_array_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__to_oui_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"toOuiString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#toOuiString()>
pub fn MacAddress::to_oui_string(
  self : MacAddress,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__to_oui_string.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MacAddress::to_oui_string_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a human-readable representation of this MacAddress.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#toString()>
pub fn MacAddress::to_string_(
  self : MacAddress,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_mac_address__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MacAddress::to_string__available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_mac_address__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/MacAddress", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/MacAddress#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] MacAddress::write_to_parcel(
  self : MacAddress,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_mac_address__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn MacAddress::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MacAddress::cast(obj : T) -> MacAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
