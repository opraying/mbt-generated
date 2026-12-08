///|
/// An object describing a network that the application is interested in.
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest>
/// java: android.net.NetworkRequest
pub struct NetworkRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkRequest with fn from_jobject(obj) {
  NetworkRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkRequest with fn static_class_name() {
  Some(b"android/net/NetworkRequest")
}

///|
pub impl Eq for NetworkRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkRequest with Eq::{equal, not_equal}

///|
pub extend NetworkRequest with Hash::{hash_combine, hash}

///|
pub extend NetworkRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "NetworkRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend NetworkRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkRequest {
  fn as_network_request(Self) -> NetworkRequest
}

///|
pub impl IsNetworkRequest for NetworkRequest with fn as_network_request(self) {
  self
}

///|
pub extend NetworkRequest with IsNetworkRequest::{as_network_request}

///|
pub impl @AndroidOs.IsParcelable for NetworkRequest with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NetworkRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NetworkRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkRequest with @JavaLang.IsObject::{as_object}

///|
let f_network_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/NetworkRequest;>;
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#CREATOR>
pub fn NetworkRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_network_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_network_request__can_be_satisfied_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"canBeSatisfiedBy", b"(Landroid/net/NetworkCapabilities;)Z",
  false,
)

///|
/// Returns true if and only if the capabilities requested in this NetworkRequest are satisfied by the provided `NetworkCapabilities`.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#canBeSatisfiedBy(android.net.NetworkCapabilities)>
pub fn[T : IsNetworkCapabilities] NetworkRequest::can_be_satisfied_by(
  self : NetworkRequest,
  nc : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match nc {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network_capabilities().as_jobject()
  }
  let value = m_network_request__can_be_satisfied_by.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn NetworkRequest::can_be_satisfied_by_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_request__capabilities : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"getCapabilities", b"()[I", false,
)

///|
/// Gets all the capabilities set on this `NetworkRequest` instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#getCapabilities()>
pub fn NetworkRequest::capabilities(
  self : NetworkRequest,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_network_request__capabilities.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest::capabilities_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_network_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#describeContents()>
pub fn NetworkRequest::describe_contents(self : NetworkRequest) -> Int32 {
  let value = m_network_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_network_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] NetworkRequest::equals(
  self : NetworkRequest,
  obj : T?,
) -> Bool {
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_network_request__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_network_request__has_capability : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"hasCapability", b"(I)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#hasCapability(int)>
pub fn NetworkRequest::has_capability(
  self : NetworkRequest,
  capability : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_network_request__has_capability.invoke_bool_i32(
    self.0,
    capability,
  )
  value
}

///|
pub fn NetworkRequest::has_capability_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_network_request__has_transport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"hasTransport", b"(I)Z", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#hasTransport(int)>
pub fn NetworkRequest::has_transport(
  self : NetworkRequest,
  transport_type : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_network_request__has_transport.invoke_bool_i32(
    self.0,
    transport_type,
  )
  value
}

///|
pub fn NetworkRequest::has_transport_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_network_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#hashCode()>
pub fn NetworkRequest::hash_code(self : NetworkRequest) -> Int32 {
  let value = m_network_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_network_request__network_specifier : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"getNetworkSpecifier", b"()Landroid/net/NetworkSpecifier;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#getNetworkSpecifier()>
pub fn NetworkRequest::network_specifier(
  self : NetworkRequest,
) -> NetworkSpecifier? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_network_request__network_specifier.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkSpecifier::from_jobject(obj))
  }
}

///|
pub fn NetworkRequest::network_specifier_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_request__subscription_ids : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"getSubscriptionIds", b"()Ljava/util/Set;", false,
)

///|
/// Gets all the subscription ids set on this `NetworkRequest` instance.
/// signature: ()Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#getSubscriptionIds()>
pub fn NetworkRequest::subscription_ids(
  self : NetworkRequest,
) -> @JavaUtil.Set[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_network_request__subscription_ids.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest::subscription_ids_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_network_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#toString()>
pub fn NetworkRequest::to_string_(self : NetworkRequest) -> String? {
  let value = m_network_request__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_network_request__transport_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"getTransportTypes", b"()[I", false,
)

///|
/// Gets all the transports set on this `NetworkRequest` instance.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#getTransportTypes()>
pub fn NetworkRequest::transport_types(
  self : NetworkRequest,
) -> @JniRuntime.JIntArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_network_request__transport_types.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JIntArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JIntArray::from_jobject(obj)
  }
}

///|
pub fn NetworkRequest::transport_types_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_network_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NetworkRequest::write_to_parcel(
  self : NetworkRequest,
  dest : T,
  flags : Int32,
) -> Unit {
  m_network_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkRequest::cast(
  obj : T,
) -> NetworkRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
