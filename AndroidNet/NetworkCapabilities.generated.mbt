///|
/// Representation of the capabilities of an active network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities>
/// java: android.net.NetworkCapabilities
pub struct NetworkCapabilities(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkCapabilities with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkCapabilities with fn from_jobject(
  obj,
) {
  NetworkCapabilities(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkCapabilities with fn static_class_name() {
  Some(b"android/net/NetworkCapabilities")
}

///|
pub impl Eq for NetworkCapabilities with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkCapabilities with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkCapabilities with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkCapabilities with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkCapabilities with Eq::{equal, not_equal}

///|
pub extend NetworkCapabilities with Hash::{hash_combine, hash}

///|
pub extend NetworkCapabilities with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkCapabilities with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkCapabilities",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkCapabilities with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkCapabilities {
  fn as_network_capabilities(Self) -> NetworkCapabilities
}

///|
pub impl IsNetworkCapabilities for NetworkCapabilities with fn as_network_capabilities(
  self,
) {
  self
}

///|
pub extend NetworkCapabilities with IsNetworkCapabilities::{
  as_network_capabilities,
}

///|
pub impl @AndroidOs.IsParcelable for NetworkCapabilities with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NetworkCapabilities with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NetworkCapabilities with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkCapabilities with @JavaLang.IsObject::{as_object}

///|
let f_network_capabilities__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkCapabilities", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/NetworkCapabilities;>;
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#CREATOR>
pub fn NetworkCapabilities::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_network_capabilities__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_CAPTIVE_PORTAL>
pub const NetworkCapabilities_NET_CAPABILITY_CAPTIVE_PORTAL : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_CBS>
pub const NetworkCapabilities_NET_CAPABILITY_CBS : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_DUN>
pub const NetworkCapabilities_NET_CAPABILITY_DUN : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_EIMS>
pub const NetworkCapabilities_NET_CAPABILITY_EIMS : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_ENTERPRISE>
pub const NetworkCapabilities_NET_CAPABILITY_ENTERPRISE : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_FOREGROUND>
pub const NetworkCapabilities_NET_CAPABILITY_FOREGROUND : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_FOTA>
pub const NetworkCapabilities_NET_CAPABILITY_FOTA : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_HEAD_UNIT>
pub const NetworkCapabilities_NET_CAPABILITY_HEAD_UNIT : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_IA>
pub const NetworkCapabilities_NET_CAPABILITY_IA : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_IMS>
pub const NetworkCapabilities_NET_CAPABILITY_IMS : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_INTERNET>
pub const NetworkCapabilities_NET_CAPABILITY_INTERNET : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_LOCAL_NETWORK>
pub const NetworkCapabilities_NET_CAPABILITY_LOCAL_NETWORK : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_MCX>
pub const NetworkCapabilities_NET_CAPABILITY_MCX : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_MMS>
pub const NetworkCapabilities_NET_CAPABILITY_MMS : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_MMTEL>
pub const NetworkCapabilities_NET_CAPABILITY_MMTEL : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_CONGESTED>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_CONGESTED : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_METERED>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_METERED : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_RESTRICTED>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_RESTRICTED : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_ROAMING>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_ROAMING : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_SUSPENDED>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_SUSPENDED : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_NOT_VPN>
pub const NetworkCapabilities_NET_CAPABILITY_NOT_VPN : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_PRIORITIZE_BANDWIDTH>
pub const NetworkCapabilities_NET_CAPABILITY_PRIORITIZE_BANDWIDTH : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_PRIORITIZE_LATENCY>
pub const NetworkCapabilities_NET_CAPABILITY_PRIORITIZE_LATENCY : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_RCS>
pub const NetworkCapabilities_NET_CAPABILITY_RCS : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_SUPL>
pub const NetworkCapabilities_NET_CAPABILITY_SUPL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_TEMPORARILY_NOT_METERED>
pub const NetworkCapabilities_NET_CAPABILITY_TEMPORARILY_NOT_METERED : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_TRUSTED>
pub const NetworkCapabilities_NET_CAPABILITY_TRUSTED : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_VALIDATED>
pub const NetworkCapabilities_NET_CAPABILITY_VALIDATED : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_WIFI_P2P>
pub const NetworkCapabilities_NET_CAPABILITY_WIFI_P2P : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_CAPABILITY_XCAP>
pub const NetworkCapabilities_NET_CAPABILITY_XCAP : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_ENTERPRISE_ID_1>
pub const NetworkCapabilities_NET_ENTERPRISE_ID_1 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_ENTERPRISE_ID_2>
pub const NetworkCapabilities_NET_ENTERPRISE_ID_2 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_ENTERPRISE_ID_3>
pub const NetworkCapabilities_NET_ENTERPRISE_ID_3 : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_ENTERPRISE_ID_4>
pub const NetworkCapabilities_NET_ENTERPRISE_ID_4 : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NET_ENTERPRISE_ID_5>
pub const NetworkCapabilities_NET_ENTERPRISE_ID_5 : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#SIGNAL_STRENGTH_UNSPECIFIED>
pub const NetworkCapabilities_SIGNAL_STRENGTH_UNSPECIFIED : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_BLUETOOTH>
pub const NetworkCapabilities_TRANSPORT_BLUETOOTH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_CELLULAR>
pub const NetworkCapabilities_TRANSPORT_CELLULAR : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_ETHERNET>
pub const NetworkCapabilities_TRANSPORT_ETHERNET : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_LOWPAN>
pub const NetworkCapabilities_TRANSPORT_LOWPAN : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_SATELLITE>
pub const NetworkCapabilities_TRANSPORT_SATELLITE : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_THREAD>
pub const NetworkCapabilities_TRANSPORT_THREAD : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_USB>
pub const NetworkCapabilities_TRANSPORT_USB : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_VPN>
pub const NetworkCapabilities_TRANSPORT_VPN : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_WIFI>
pub const NetworkCapabilities_TRANSPORT_WIFI : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#TRANSPORT_WIFI_AWARE>
pub const NetworkCapabilities_TRANSPORT_WIFI_AWARE : Int32 = 5

///|
let m_network_capabilities__capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getCapabilities", b"()[I", false,
)

///|
/// Gets all the capabilities set on this `NetworkCapability` instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getCapabilities()>
pub fn NetworkCapabilities::capabilities(
  self : NetworkCapabilities,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_network_capabilities__capabilities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn NetworkCapabilities::capabilities_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_network_capabilities__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#describeContents()>
pub fn NetworkCapabilities::describe_contents(
  self : NetworkCapabilities,
) -> Int32 {
  let value = m_network_capabilities__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_network_capabilities__enterprise_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getEnterpriseIds", b"()[I", false,
)

///|
/// Get enteprise identifiers set.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getEnterpriseIds()>
pub fn NetworkCapabilities::enterprise_ids(
  self : NetworkCapabilities,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_network_capabilities__enterprise_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn NetworkCapabilities::enterprise_ids_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_network_capabilities__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkCapabilities::equals(
  self : NetworkCapabilities,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_network_capabilities__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_network_capabilities__has_capability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"hasCapability", b"(I)Z", false,
)

///|
/// Tests for the presence of a capability on this instance.
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#hasCapability(int)>
pub fn NetworkCapabilities::has_capability(
  self : NetworkCapabilities,
  capability : Int32,
) -> Bool {
  let value = m_network_capabilities__has_capability.invoke_bool_i32(
    self.0,
    capability,
  )
  value
}

///|
let m_network_capabilities__has_enterprise_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"hasEnterpriseId", b"(I)Z", false,
)

///|
/// Tests for the presence of an enterprise capability identifier on this instance.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#hasEnterpriseId(int)>
pub fn NetworkCapabilities::has_enterprise_id(
  self : NetworkCapabilities,
  enterprise_id : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_network_capabilities__has_enterprise_id.invoke_bool_i32(
    self.0,
    enterprise_id,
  )
  value
}

///|
pub fn NetworkCapabilities::has_enterprise_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_network_capabilities__has_transport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"hasTransport", b"(I)Z", false,
)

///|
/// Tests for the presence of a transport on this instance.
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#hasTransport(int)>
pub fn NetworkCapabilities::has_transport(
  self : NetworkCapabilities,
  transport_type : Int32,
) -> Bool {
  let value = m_network_capabilities__has_transport.invoke_bool_i32(
    self.0,
    transport_type,
  )
  value
}

///|
let m_network_capabilities__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#hashCode()>
pub fn NetworkCapabilities::hash_code(self : NetworkCapabilities) -> Int32 {
  let value = m_network_capabilities__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_network_capabilities__link_downstream_bandwidth_kbps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getLinkDownstreamBandwidthKbps", b"()I",
  false,
)

///|
/// Retrieves the downstream bandwidth for this network in Kbps.
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getLinkDownstreamBandwidthKbps()>
pub fn NetworkCapabilities::link_downstream_bandwidth_kbps(
  self : NetworkCapabilities,
) -> Int32 {
  let value = m_network_capabilities__link_downstream_bandwidth_kbps.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_network_capabilities__link_upstream_bandwidth_kbps : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getLinkUpstreamBandwidthKbps", b"()I", false,
)

///|
/// Retrieves the upstream bandwidth for this network in Kbps.
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getLinkUpstreamBandwidthKbps()>
pub fn NetworkCapabilities::link_upstream_bandwidth_kbps(
  self : NetworkCapabilities,
) -> Int32 {
  let value = m_network_capabilities__link_upstream_bandwidth_kbps.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_network_capabilities__network_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getNetworkSpecifier", b"()Landroid/net/NetworkSpecifier;",
  false,
)

///|
/// Gets the optional bearer specific network specifier.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getNetworkSpecifier()>
pub fn NetworkCapabilities::network_specifier(
  self : NetworkCapabilities,
) -> NetworkSpecifier? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_network_capabilities__network_specifier.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkSpecifier::from_jobject(obj))
  }
}

///|
pub fn NetworkCapabilities::network_specifier_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_capabilities__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"<init>", b"(Landroid/net/NetworkCapabilities;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NetworkCapabilities(android.net.NetworkCapabilities)>
pub fn[T : IsNetworkCapabilities] NetworkCapabilities::new(
  nc : T,
) -> NetworkCapabilities {
  let made = m_network_capabilities__new.invoke_new_obj(
    nc.as_network_capabilities().as_jobject(),
  )
  match made {
    Some(obj) => NetworkCapabilities::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkCapabilities::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_network_capabilities__new_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#NetworkCapabilities()>
pub fn NetworkCapabilities::new_noargs() -> NetworkCapabilities raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_network_capabilities__new_noargs.invoke_new_0()
  match made {
    Some(obj) => NetworkCapabilities::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkCapabilities::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NetworkCapabilities::new_noargs_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_capabilities__owner_uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getOwnerUid", b"()I", false,
)

///|
/// Retrieves the UID of the app that owns this network.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getOwnerUid()>
pub fn NetworkCapabilities::owner_uid(
  self : NetworkCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_network_capabilities__owner_uid.invoke_i32_0(self.0)
  value
}

///|
pub fn NetworkCapabilities::owner_uid_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_capabilities__signal_strength : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getSignalStrength", b"()I", false,
)

///|
/// Retrieves the signal strength.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getSignalStrength()>
pub fn NetworkCapabilities::signal_strength(
  self : NetworkCapabilities,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_network_capabilities__signal_strength.invoke_i32_0(self.0)
  value
}

///|
pub fn NetworkCapabilities::signal_strength_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_network_capabilities__subscription_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getSubscriptionIds", b"()Ljava/util/Set;",
  false,
)

///|
/// Gets the subscription ID set that associated to this network or request.
/// signature: ()Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getSubscriptionIds()>
pub fn NetworkCapabilities::subscription_ids(
  self : NetworkCapabilities,
) -> @JavaUtil.Set[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_network_capabilities__subscription_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn NetworkCapabilities::subscription_ids_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_network_capabilities__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#toString()>
pub fn NetworkCapabilities::to_string_(self : NetworkCapabilities) -> String {
  let value = m_network_capabilities__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_network_capabilities__transport_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"getTransportInfo", b"()Landroid/net/TransportInfo;",
  false,
)

///|
/// Returns a transport-specific information container.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#getTransportInfo()>
pub fn NetworkCapabilities::transport_info(
  self : NetworkCapabilities,
) -> TransportInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_network_capabilities__transport_info.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(TransportInfo::from_jobject(obj))
  }
}

///|
pub fn NetworkCapabilities::transport_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_network_capabilities__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkCapabilities", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkCapabilities#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NetworkCapabilities::write_to_parcel(
  self : NetworkCapabilities,
  dest : T,
  flags : Int32,
) -> Unit {
  m_network_capabilities__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkCapabilities::cast(
  obj : T,
) -> NetworkCapabilities? {
  @JniRuntime.cast(obj.as_jobject())
}
