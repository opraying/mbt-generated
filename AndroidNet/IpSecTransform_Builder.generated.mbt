///|
/// This class is used to build `IpSecTransform` objects.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder>
/// java: android.net.IpSecTransform$Builder
pub struct IpSecTransform_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IpSecTransform_Builder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransform_Builder with fn from_jobject(
  obj,
) {
  IpSecTransform_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for IpSecTransform_Builder with fn static_class_name() {
  Some(b"android/net/IpSecTransform$Builder")
}

///|
pub impl Eq for IpSecTransform_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IpSecTransform_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IpSecTransform_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IpSecTransform_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IpSecTransform_Builder with Eq::{equal, not_equal}

///|
pub extend IpSecTransform_Builder with Hash::{hash_combine, hash}

///|
pub extend IpSecTransform_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for IpSecTransform_Builder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IpSecTransform_Builder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IpSecTransform_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsIpSecTransform_Builder {
  fn as_ip_sec_transform_builder(Self) -> IpSecTransform_Builder
}

///|
pub impl IsIpSecTransform_Builder for IpSecTransform_Builder with fn as_ip_sec_transform_builder(
  self,
) {
  self
}

///|
pub extend IpSecTransform_Builder with IsIpSecTransform_Builder::{
  as_ip_sec_transform_builder,
}

///|
pub impl @JavaLang.IsObject for IpSecTransform_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IpSecTransform_Builder with @JavaLang.IsObject::{as_object}

///|
let m_ip_sec_transform_builder__build_transport_mode_transform : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"buildTransportModeTransform", b"(Ljava/net/InetAddress;Landroid/net/IpSecManager$SecurityParameterIndex;)Landroid/net/IpSecTransform;",
  false,
)

///|
/// Build a transport mode `IpSecTransform`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#buildTransportModeTransform(java.net.InetAddress,%20android.net.IpSecManager.SecurityParameterIndex)>
pub fn[T0 : @JavaNet.IsInetAddress, T1 : IsIpSecManager_SecurityParameterIndex] IpSecTransform_Builder::build_transport_mode_transform(
  self : IpSecTransform_Builder,
  source_address : T0,
  spi : T1,
) -> IpSecTransform raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_transform_builder__build_transport_mode_transform.invoke_obj_obj_obj(
    self.0,
    source_address.as_inet_address().as_jobject(),
    spi.as_ip_sec_manager_security_parameter_index().as_jobject(),
  )
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransform::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransform::from_jobject(obj)
  }
}

///|
pub fn IpSecTransform_Builder::build_transport_mode_transform_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"<init>", b"(Landroid/content/Context;)V",
  false,
)

///|
/// Create a new IpSecTransform.Builder.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#Builder(android.content.Context)>
pub fn IpSecTransform_Builder::new(
  context : @JniRuntime.JObject,
) -> IpSecTransform_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let made = m_ip_sec_transform_builder__new.invoke_new_obj(
    context.as_jobject(),
  )
  match made {
    Some(obj) => IpSecTransform_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IpSecTransform_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn IpSecTransform_Builder::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform_builder__set_authenticated_encryption : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"setAuthenticatedEncryption", b"(Landroid/net/IpSecAlgorithm;)Landroid/net/IpSecTransform$Builder;",
  false,
)

///|
/// Set the authenticated encryption algorithm.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#setAuthenticatedEncryption(android.net.IpSecAlgorithm)>
pub fn[T : IsIpSecAlgorithm] IpSecTransform_Builder::set_authenticated_encryption(
  self : IpSecTransform_Builder,
  algo : T,
) -> IpSecTransform_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_transform_builder__set_authenticated_encryption.invoke_obj_obj(
    self.0,
    algo.as_ip_sec_algorithm().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransform_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransform_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransform_Builder::set_authenticated_encryption_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform_builder__set_authentication : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"setAuthentication", b"(Landroid/net/IpSecAlgorithm;)Landroid/net/IpSecTransform$Builder;",
  false,
)

///|
/// Set the authentication (integrity) algorithm.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#setAuthentication(android.net.IpSecAlgorithm)>
pub fn[T : IsIpSecAlgorithm] IpSecTransform_Builder::set_authentication(
  self : IpSecTransform_Builder,
  algo : T,
) -> IpSecTransform_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_transform_builder__set_authentication.invoke_obj_obj(
    self.0,
    algo.as_ip_sec_algorithm().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransform_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransform_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransform_Builder::set_authentication_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform_builder__set_encryption : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"setEncryption", b"(Landroid/net/IpSecAlgorithm;)Landroid/net/IpSecTransform$Builder;",
  false,
)

///|
/// Set the encryption algorithm.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#setEncryption(android.net.IpSecAlgorithm)>
pub fn[T : IsIpSecAlgorithm] IpSecTransform_Builder::set_encryption(
  self : IpSecTransform_Builder,
  algo : T,
) -> IpSecTransform_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_ip_sec_transform_builder__set_encryption.invoke_obj_obj(
    self.0,
    algo.as_ip_sec_algorithm().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransform_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransform_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransform_Builder::set_encryption_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_ip_sec_transform_builder__set_ipv4encapsulation : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/IpSecTransform$Builder", b"setIpv4Encapsulation", b"(Landroid/net/IpSecManager$UdpEncapsulationSocket;I)Landroid/net/IpSecTransform$Builder;",
  false,
)

///|
/// Add UDP encapsulation to an IPv4 transform.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/IpSecTransform.Builder#setIpv4Encapsulation(android.net.IpSecManager.UdpEncapsulationSocket,%20int)>
pub fn[T : IsIpSecManager_UdpEncapsulationSocket] IpSecTransform_Builder::set_ipv4encapsulation(
  self : IpSecTransform_Builder,
  local_socket : T,
  remote_port : Int32,
) -> IpSecTransform_Builder raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_ip_sec_transform_builder__set_ipv4encapsulation.borrow_args(2)
  let held0 = local_socket
    .as_ip_sec_manager_udp_encapsulation_socket()
    .as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, remote_port)
  let value = m_ip_sec_transform_builder__set_ipv4encapsulation.invoke_obj(
    self.0,
    args,
  )
  m_ip_sec_transform_builder__set_ipv4encapsulation.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      IpSecTransform_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => IpSecTransform_Builder::from_jobject(obj)
  }
}

///|
pub fn IpSecTransform_Builder::set_ipv4encapsulation_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] IpSecTransform_Builder::cast(
  obj : T,
) -> IpSecTransform_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
