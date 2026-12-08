///|
/// Identifies an IP address on a network link.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress>
/// java: android.net.LinkAddress
pub struct LinkAddress(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LinkAddress with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LinkAddress with fn from_jobject(obj) {
  LinkAddress(obj)
}

///|
pub impl @JniRuntime.JavaObject for LinkAddress with fn static_class_name() {
  Some(b"android/net/LinkAddress")
}

///|
pub impl Eq for LinkAddress with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LinkAddress with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LinkAddress with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LinkAddress with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LinkAddress with Eq::{equal, not_equal}

///|
pub extend LinkAddress with Hash::{hash_combine, hash}

///|
pub extend LinkAddress with Show::{output, to_string}

///|
pub impl @debug.Debug for LinkAddress with fn to_repr(self) {
  @debug.Repr::opaque_("LinkAddress", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend LinkAddress with @debug.Debug::{to_repr}

///|
pub(open) trait IsLinkAddress {
  fn as_link_address(Self) -> LinkAddress
}

///|
pub impl IsLinkAddress for LinkAddress with fn as_link_address(self) {
  self
}

///|
pub extend LinkAddress with IsLinkAddress::{as_link_address}

///|
pub impl @AndroidOs.IsParcelable for LinkAddress with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend LinkAddress with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for LinkAddress with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LinkAddress with @JavaLang.IsObject::{as_object}

///|
let f_link_address__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/LinkAddress", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/LinkAddress;>;
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#CREATOR>
pub fn LinkAddress::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_link_address__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_link_address__address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"getAddress", b"()Ljava/net/InetAddress;", false,
)

///|
/// Returns the `InetAddress` of this `LinkAddress`.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#getAddress()>
pub fn LinkAddress::address(self : LinkAddress) -> @JavaNet.InetAddress? {
  let value = m_link_address__address.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.InetAddress::from_jobject(obj))
  }
}

///|
let m_link_address__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#describeContents()>
pub fn LinkAddress::describe_contents(self : LinkAddress) -> Int32 {
  let value = m_link_address__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_link_address__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Compares this `LinkAddress` instance against `obj`.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] LinkAddress::equals(
  self : LinkAddress,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_link_address__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_link_address__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"getFlags", b"()I", false,
)

///|
/// Returns the flags of this `LinkAddress`.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#getFlags()>
pub fn LinkAddress::flags(self : LinkAddress) -> Int32 {
  let value = m_link_address__flags.invoke_i32_0(self.0)
  value
}

///|
let m_link_address__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"hashCode", b"()I", false,
)

///|
/// Returns a hashcode for this address.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#hashCode()>
pub fn LinkAddress::hash_code(self : LinkAddress) -> Int32 {
  let value = m_link_address__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_link_address__prefix_length : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"getPrefixLength", b"()I", false,
)

///|
/// Returns the prefix length of this `LinkAddress`.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#getPrefixLength()>
pub fn LinkAddress::prefix_length(self : LinkAddress) -> Int32 {
  let value = m_link_address__prefix_length.invoke_i32_0(self.0)
  value
}

///|
let m_link_address__scope : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"getScope", b"()I", false,
)

///|
/// Returns the scope of this `LinkAddress`.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#getScope()>
pub fn LinkAddress::scope(self : LinkAddress) -> Int32 {
  let value = m_link_address__scope.invoke_i32_0(self.0)
  value
}

///|
let m_link_address__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Returns a string representation of this address, such as "192.0.2.1/24" or "2001:db8::1/64".
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#toString()>
pub fn LinkAddress::to_string_(self : LinkAddress) -> String? {
  let value = m_link_address__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_link_address__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/LinkAddress", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface.
/// Docs: <https://developer.android.com/reference/android/net/LinkAddress#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] LinkAddress::write_to_parcel(
  self : LinkAddress,
  dest : T,
  flags : Int32,
) -> Unit {
  m_link_address__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] LinkAddress::cast(obj : T) -> LinkAddress? {
  @JniRuntime.cast(obj.as_jobject())
}
