///|
/// Class that describes static IP configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration>
/// java: android.net.StaticIpConfiguration
pub struct StaticIpConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration with fn from_jobject(
  obj,
) {
  StaticIpConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for StaticIpConfiguration with fn static_class_name() {
  Some(b"android/net/StaticIpConfiguration")
}

///|
pub impl Eq for StaticIpConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StaticIpConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StaticIpConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StaticIpConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StaticIpConfiguration with Eq::{equal, not_equal}

///|
pub extend StaticIpConfiguration with Hash::{hash_combine, hash}

///|
pub extend StaticIpConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for StaticIpConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StaticIpConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StaticIpConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsStaticIpConfiguration {
  fn as_static_ip_configuration(Self) -> StaticIpConfiguration
}

///|
pub impl IsStaticIpConfiguration for StaticIpConfiguration with fn as_static_ip_configuration(
  self,
) {
  self
}

///|
pub extend StaticIpConfiguration with IsStaticIpConfiguration::{
  as_static_ip_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for StaticIpConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend StaticIpConfiguration with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for StaticIpConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StaticIpConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_static_ip_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/StaticIpConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/StaticIpConfiguration;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#CREATOR>
pub fn StaticIpConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_static_ip_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#describeContents()>
pub fn StaticIpConfiguration::describe_contents(
  self : StaticIpConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn StaticIpConfiguration::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__dns_servers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"getDnsServers", b"()Ljava/util/List;",
  false,
)

///|
/// Get the DNS servers included in the configuration.
/// signature: ()Ljava/util/List<Ljava/net/InetAddress;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#getDnsServers()>
pub fn StaticIpConfiguration::dns_servers(
  self : StaticIpConfiguration,
) -> @JavaUtil.List[@JavaNet.InetAddress] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__dns_servers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration::dns_servers_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__domains : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"getDomains", b"()Ljava/lang/String;", false,
)

///|
/// Get a `String` containing the comma separated domains to search when resolving host names on this link, in priority order.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#getDomains()>
pub fn StaticIpConfiguration::domains(
  self : StaticIpConfiguration,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__domains.invoke_string_0(self.0)
  value
}

///|
pub fn StaticIpConfiguration::domains_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StaticIpConfiguration::equals(
  self : StaticIpConfiguration,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_static_ip_configuration__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn StaticIpConfiguration::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__gateway : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"getGateway", b"()Ljava/net/InetAddress;",
  false,
)

///|
/// Get the gateway included in the configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#getGateway()>
pub fn StaticIpConfiguration::gateway(
  self : StaticIpConfiguration,
) -> @JavaNet.InetAddress? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__gateway.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaNet.InetAddress::from_jobject(obj))
  }
}

///|
pub fn StaticIpConfiguration::gateway_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#hashCode()>
pub fn StaticIpConfiguration::hash_code(
  self : StaticIpConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn StaticIpConfiguration::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__ip_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"getIpAddress", b"()Landroid/net/LinkAddress;",
  false,
)

///|
/// Get the static IP address included in the configuration.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#getIpAddress()>
pub fn StaticIpConfiguration::ip_address(
  self : StaticIpConfiguration,
) -> LinkAddress raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__ip_address.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      LinkAddress::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LinkAddress::from_jobject(obj)
  }
}

///|
pub fn StaticIpConfiguration::ip_address_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#toString()>
pub fn StaticIpConfiguration::to_string_(
  self : StaticIpConfiguration,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_static_ip_configuration__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn StaticIpConfiguration::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_static_ip_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/StaticIpConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/StaticIpConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] StaticIpConfiguration::write_to_parcel(
  self : StaticIpConfiguration,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_static_ip_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn StaticIpConfiguration::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] StaticIpConfiguration::cast(
  obj : T,
) -> StaticIpConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
