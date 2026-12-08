///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo>
/// java: android.net.nsd.NsdServiceInfo
pub struct NsdServiceInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NsdServiceInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NsdServiceInfo with fn from_jobject(obj) {
  NsdServiceInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for NsdServiceInfo with fn static_class_name() {
  Some(b"android/net/nsd/NsdServiceInfo")
}

///|
pub impl Eq for NsdServiceInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NsdServiceInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NsdServiceInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NsdServiceInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NsdServiceInfo with Eq::{equal, not_equal}

///|
pub extend NsdServiceInfo with Hash::{hash_combine, hash}

///|
pub extend NsdServiceInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for NsdServiceInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NsdServiceInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NsdServiceInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsNsdServiceInfo {
  fn as_nsd_service_info(Self) -> NsdServiceInfo
}

///|
pub impl IsNsdServiceInfo for NsdServiceInfo with fn as_nsd_service_info(self) {
  self
}

///|
pub extend NsdServiceInfo with IsNsdServiceInfo::{as_nsd_service_info}

///|
pub impl @AndroidOs.IsParcelable for NsdServiceInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NsdServiceInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NsdServiceInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NsdServiceInfo with @JavaLang.IsObject::{as_object}

///|
let f_nsd_service_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/nsd/NsdServiceInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/nsd/NsdServiceInfo;>;
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#CREATOR>
pub fn NsdServiceInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_nsd_service_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_nsd_service_info__attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getAttributes", b"()Ljava/util/Map;", false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;[B>;
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getAttributes()>
pub fn NsdServiceInfo::attributes(
  self : NsdServiceInfo,
) -> @JavaUtil.Map[@JavaLang.JString, @JniRuntime.JObject]? {
  let value = m_nsd_service_info__attributes.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Map::from_jobject(obj))
  }
}

///|
let m_nsd_service_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#describeContents()>
pub fn NsdServiceInfo::describe_contents(self : NsdServiceInfo) -> Int32 {
  let value = m_nsd_service_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_nsd_service_info__host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getHost", b"()Ljava/net/InetAddress;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getHost()>
pub fn NsdServiceInfo::host(self : NsdServiceInfo) -> @JavaNet.InetAddress? {
  let value = m_nsd_service_info__host.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.InetAddress::from_jobject(obj))
  }
}

///|
let m_nsd_service_info__host_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getHostAddresses", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Ljava/net/InetAddress;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getHostAddresses()>
pub fn NsdServiceInfo::host_addresses(
  self : NsdServiceInfo,
) -> @JavaUtil.List[@JavaNet.InetAddress] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_nsd_service_info__host_addresses.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn NsdServiceInfo::host_addresses_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_service_info__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getNetwork", b"()Landroid/net/Network;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getNetwork()>
pub fn NsdServiceInfo::network(
  self : NsdServiceInfo,
) -> @AndroidNet.Network? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_nsd_service_info__network.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
pub fn NsdServiceInfo::network_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_service_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#NsdServiceInfo()>
pub fn NsdServiceInfo::new() -> NsdServiceInfo {
  let made = m_nsd_service_info__new.invoke_new_0()
  match made {
    Some(obj) => NsdServiceInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NsdServiceInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_nsd_service_info__port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getPort", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getPort()>
pub fn NsdServiceInfo::port(self : NsdServiceInfo) -> Int32 {
  let value = m_nsd_service_info__port.invoke_i32_0(self.0)
  value
}

///|
let m_nsd_service_info__remove_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"removeAttribute", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#removeAttribute(java.lang.String)>
pub fn NsdServiceInfo::remove_attribute(
  self : NsdServiceInfo,
  key : String,
) -> Unit {
  let args = m_nsd_service_info__remove_attribute.borrow_args(1)
  args.set_string(0, key)
  m_nsd_service_info__remove_attribute.invoke_void(self.0, args)
  args.drop_locals()
  m_nsd_service_info__remove_attribute.release_args()
}

///|
let m_nsd_service_info__service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getServiceName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getServiceName()>
pub fn NsdServiceInfo::service_name(self : NsdServiceInfo) -> String? {
  let value = m_nsd_service_info__service_name.invoke_string_0(self.0)
  value
}

///|
let m_nsd_service_info__service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getServiceType", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getServiceType()>
pub fn NsdServiceInfo::service_type(self : NsdServiceInfo) -> String? {
  let value = m_nsd_service_info__service_type.invoke_string_0(self.0)
  value
}

///|
let m_nsd_service_info__set_attribute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setAttribute", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setAttribute(java.lang.String,%20java.lang.String)>
pub fn NsdServiceInfo::set_attribute(
  self : NsdServiceInfo,
  key : String,
  value : String,
) -> Unit {
  let args = m_nsd_service_info__set_attribute.borrow_args(2)
  args.set_string(0, key)
  args.set_string(1, value)
  m_nsd_service_info__set_attribute.invoke_void(self.0, args)
  args.drop_locals()
  m_nsd_service_info__set_attribute.release_args()
}

///|
let m_nsd_service_info__set_host : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setHost", b"(Ljava/net/InetAddress;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setHost(java.net.InetAddress)>
pub fn[T : @JavaNet.IsInetAddress] NsdServiceInfo::set_host(
  self : NsdServiceInfo,
  s : T,
) -> Unit {
  m_nsd_service_info__set_host.invoke_void_obj(
    self.0,
    s.as_inet_address().as_jobject(),
  )
}

///|
let m_nsd_service_info__set_host_addresses : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setHostAddresses", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Ljava/net/InetAddress;>;)V
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setHostAddresses(java.util.List)>
pub fn[T : @JavaUtil.IsList] NsdServiceInfo::set_host_addresses(
  self : NsdServiceInfo,
  addresses : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_nsd_service_info__set_host_addresses.invoke_void_obj(
    self.0,
    addresses.as_list().as_jobject(),
  )
}

///|
pub fn NsdServiceInfo::set_host_addresses_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_nsd_service_info__set_network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setNetwork", b"(Landroid/net/Network;)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setNetwork(android.net.Network)>
pub fn[T : @AndroidNet.IsNetwork] NsdServiceInfo::set_network(
  self : NsdServiceInfo,
  network : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match network {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network().as_jobject()
  }
  m_nsd_service_info__set_network.invoke_void_obj(self.0, held0)
}

///|
pub fn NsdServiceInfo::set_network_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_nsd_service_info__set_port : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setPort", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setPort(int)>
pub fn NsdServiceInfo::set_port(self : NsdServiceInfo, p : Int32) -> Unit {
  m_nsd_service_info__set_port.invoke_void_i32(self.0, p)
}

///|
let m_nsd_service_info__set_service_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setServiceName", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setServiceName(java.lang.String)>
pub fn NsdServiceInfo::set_service_name(
  self : NsdServiceInfo,
  s : String,
) -> Unit {
  let args = m_nsd_service_info__set_service_name.borrow_args(1)
  args.set_string(0, s)
  m_nsd_service_info__set_service_name.invoke_void(self.0, args)
  args.drop_locals()
  m_nsd_service_info__set_service_name.release_args()
}

///|
let m_nsd_service_info__set_service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setServiceType", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setServiceType(java.lang.String)>
pub fn NsdServiceInfo::set_service_type(
  self : NsdServiceInfo,
  s : String,
) -> Unit {
  let args = m_nsd_service_info__set_service_type.borrow_args(1)
  args.set_string(0, s)
  m_nsd_service_info__set_service_type.invoke_void(self.0, args)
  args.drop_locals()
  m_nsd_service_info__set_service_type.release_args()
}

///|
let m_nsd_service_info__set_subtypes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"setSubtypes", b"(Ljava/util/Set;)V", false,
)

///|
/// signature: (Ljava/util/Set<Ljava/lang/String;>;)V
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#setSubtypes(java.util.Set)>
pub fn[T : @JavaUtil.IsSet] NsdServiceInfo::set_subtypes(
  self : NsdServiceInfo,
  subtypes : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_nsd_service_info__set_subtypes.invoke_void_obj(
    self.0,
    subtypes.as_set().as_jobject(),
  )
}

///|
pub fn NsdServiceInfo::set_subtypes_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nsd_service_info__subtypes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"getSubtypes", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#getSubtypes()>
pub fn NsdServiceInfo::subtypes(
  self : NsdServiceInfo,
) -> @JavaUtil.Set[@JavaLang.JString] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_nsd_service_info__subtypes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn NsdServiceInfo::subtypes_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_nsd_service_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#toString()>
pub fn NsdServiceInfo::to_string_(self : NsdServiceInfo) -> String? {
  let value = m_nsd_service_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_nsd_service_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/NsdServiceInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/nsd/NsdServiceInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NsdServiceInfo::write_to_parcel(
  self : NsdServiceInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_nsd_service_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NsdServiceInfo::cast(
  obj : T,
) -> NsdServiceInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
