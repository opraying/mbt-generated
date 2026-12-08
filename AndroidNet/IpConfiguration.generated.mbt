///|
/// A class representing the IP configuration of a network.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration>
/// java: android.net.IpConfiguration
pub struct IpConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpConfiguration with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpConfiguration with fn from_jobject(obj) {
  IpConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpConfiguration with fn static_class_name() {
  Some(b"android/net/IpConfiguration")
}

///|
pub impl Eq for IpConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpConfiguration with Eq::{equal, not_equal}

///|
pub extend IpConfiguration with Hash::{hash_combine, hash}

///|
pub extend IpConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for IpConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpConfiguration {
  fn as_ip_configuration(Self) -> IpConfiguration
}

///|
pub impl IsIpConfiguration for IpConfiguration with fn as_ip_configuration(self) {
  self
}

///|
pub extend IpConfiguration with IsIpConfiguration::{as_ip_configuration}

///|
pub impl @AndroidOs.IsParcelable for IpConfiguration with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend IpConfiguration with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for IpConfiguration with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_ip_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/IpConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/IpConfiguration;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#CREATOR>
pub fn IpConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_ip_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn IpConfiguration::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#describeContents()>
pub fn IpConfiguration::describe_contents(
  self : IpConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn IpConfiguration::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] IpConfiguration::equals(
  self : IpConfiguration,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ip_configuration__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn IpConfiguration::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#hashCode()>
pub fn IpConfiguration::hash_code(
  self : IpConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn IpConfiguration::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__http_proxy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"getHttpProxy", b"()Landroid/net/ProxyInfo;",
  false,
)

///|
/// The proxy configuration of this object.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#getHttpProxy()>
pub fn IpConfiguration::http_proxy(
  self : IpConfiguration,
) -> ProxyInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration__http_proxy.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ProxyInfo::from_jobject(obj))
  }
}

///|
pub fn IpConfiguration::http_proxy_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__static_ip_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"getStaticIpConfiguration", b"()Landroid/net/StaticIpConfiguration;",
  false,
)

///|
/// Get the current static IP configuration (possibly null).
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#getStaticIpConfiguration()>
pub fn IpConfiguration::static_ip_configuration(
  self : IpConfiguration,
) -> StaticIpConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration__static_ip_configuration.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(StaticIpConfiguration::from_jobject(obj))
  }
}

///|
pub fn IpConfiguration::static_ip_configuration_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#toString()>
pub fn IpConfiguration::to_string_(
  self : IpConfiguration,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ip_configuration__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn IpConfiguration::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ip_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] IpConfiguration::write_to_parcel(
  self : IpConfiguration,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_ip_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn IpConfiguration::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpConfiguration::cast(
  obj : T,
) -> IpConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
