///|
/// This class represents an IP prefix, i.e., a contiguous block of IP addresses aligned on a power of two boundary (also known as an "IP subnet").
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix>
/// java: android.net.IpPrefix
pub struct IpPrefix(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpPrefix with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpPrefix with fn from_jobject(obj) {
  IpPrefix(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpPrefix with fn static_class_name() {
  Some(b"android/net/IpPrefix")
}

///|
pub impl Eq for IpPrefix with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpPrefix with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpPrefix with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpPrefix with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpPrefix with Eq::{equal, not_equal}

///|
pub extend IpPrefix with Hash::{hash_combine, hash}

///|
pub extend IpPrefix with Show::{output, to_string}

///|
pub impl @debug.Debug for IpPrefix with fn to_repr(self) {
  @debug.Repr::opaque_("IpPrefix", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend IpPrefix with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpPrefix {
  fn as_ip_prefix(Self) -> IpPrefix
}

///|
pub impl IsIpPrefix for IpPrefix with fn as_ip_prefix(self) {
  self
}

///|
pub extend IpPrefix with IsIpPrefix::{as_ip_prefix}

///|
pub impl @AndroidOs.IsParcelable for IpPrefix with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IpPrefix with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IpPrefix with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpPrefix with @JavaLang.IsObject::{as_object}

///|
let f_ip_prefix__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/IpPrefix", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/IpPrefix;>;
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#CREATOR>
pub fn IpPrefix::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_ip_prefix__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_ip_prefix__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"getAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Returns a copy of the first IP address in the prefix.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#getAddress()>
pub fn IpPrefix::address(self : IpPrefix) -> @JavaNet.InetAddress {
  let value = m_ip_prefix__address.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaNet.InetAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaNet.InetAddress::from_jobject(obj)
  }
}

///|
let m_ip_prefix__contains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"contains", b"(Ljava/net/InetAddress;)Z", false,
)

///|
/// Determines whether the prefix contains the specified address.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#contains(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] IpPrefix::contains(
  self : IpPrefix,
  address : T,
) -> Bool {
  let value = m_ip_prefix__contains.invoke_bool_obj(
    self.0,
    address.as_inet_address().as_jobject(),
  )
  value
}

///|
let m_ip_prefix__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#describeContents()>
pub fn IpPrefix::describe_contents(self : IpPrefix) -> Int32 {
  let value = m_ip_prefix__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_ip_prefix__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this `IpPrefix` object against the specified object in `obj`.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IpPrefix::equals(
  self : IpPrefix,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ip_prefix__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_ip_prefix__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"hashCode", b"()I", false,
)

///|
/// Gets the hashcode of the represented IP prefix.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#hashCode()>
pub fn IpPrefix::hash_code(self : IpPrefix) -> Int32 {
  let value = m_ip_prefix__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_ip_prefix__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"<init>", b"(Ljava/net/InetAddress;I)V", false,
)

///|
/// Constructs a new `IpPrefix` from an IPv4 or IPv6 address and a prefix length.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#IpPrefix(java.net.InetAddress,%20int)>
pub fn[T : @JavaNet.IsInetAddress] IpPrefix::new(
  address : T,
  prefix_length : Int32,
) -> IpPrefix raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_ip_prefix__new.borrow_args(2)
  let held0 = address.as_inet_address().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, prefix_length)
  let made = m_ip_prefix__new.invoke_new(args)
  m_ip_prefix__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => IpPrefix::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpPrefix::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpPrefix::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_prefix__prefix_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"getPrefixLength", b"()I", false,
)

///|
/// Returns the prefix length of this `IpPrefix`.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#getPrefixLength()>
pub fn IpPrefix::prefix_length(self : IpPrefix) -> Int32 {
  let value = m_ip_prefix__prefix_length.invoke_i32_0(self.0)
  value
}

///|
let m_ip_prefix__raw_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"getRawAddress", b"()[B", false,
)

///|
/// Returns a copy of the IP address bytes in network order (the highest order byte is the zeroth element).
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#getRawAddress()>
pub fn IpPrefix::raw_address(self : IpPrefix) -> @JniRuntime.JByteArray {
  let value = m_ip_prefix__raw_address.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_ip_prefix__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this `IpPrefix`.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#toString()>
pub fn IpPrefix::to_string_(self : IpPrefix) -> String? {
  let value = m_ip_prefix__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_ip_prefix__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpPrefix", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/IpPrefix#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IpPrefix::write_to_parcel(
  self : IpPrefix,
  dest : T,
  flags : Int32,
) -> Unit {
  m_ip_prefix__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] IpPrefix::cast(obj : T) -> IpPrefix? {
  @JniRuntime.cast(obj.as_jobject())
}
