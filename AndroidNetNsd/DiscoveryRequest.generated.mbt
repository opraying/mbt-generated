///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest>
/// java: android.net.nsd.DiscoveryRequest
pub struct DiscoveryRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest with fn from_jobject(obj) {
  DiscoveryRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for DiscoveryRequest with fn static_class_name() {
  Some(b"android/net/nsd/DiscoveryRequest")
}

///|
pub impl Eq for DiscoveryRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DiscoveryRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DiscoveryRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DiscoveryRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DiscoveryRequest with Eq::{equal, not_equal}

///|
pub extend DiscoveryRequest with Hash::{hash_combine, hash}

///|
pub extend DiscoveryRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for DiscoveryRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DiscoveryRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DiscoveryRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsDiscoveryRequest {
  fn as_discovery_request(Self) -> DiscoveryRequest
}

///|
pub impl IsDiscoveryRequest for DiscoveryRequest with fn as_discovery_request(
  self,
) {
  self
}

///|
pub extend DiscoveryRequest with IsDiscoveryRequest::{as_discovery_request}

///|
pub impl @AndroidOs.IsParcelable for DiscoveryRequest with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend DiscoveryRequest with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for DiscoveryRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DiscoveryRequest with @JavaLang.IsObject::{as_object}

///|
let f_discovery_request__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/nsd/DiscoveryRequest", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/nsd/DiscoveryRequest;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#CREATOR>
pub fn DiscoveryRequest::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_discovery_request__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn DiscoveryRequest::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"describeContents", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#describeContents()>
pub fn DiscoveryRequest::describe_contents(
  self : DiscoveryRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn DiscoveryRequest::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] DiscoveryRequest::equals(
  self : DiscoveryRequest,
  other : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__equals.invoke_bool_obj(
    self.0,
    other.as_object().as_jobject(),
  )
  value
}

///|
pub fn DiscoveryRequest::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#hashCode()>
pub fn DiscoveryRequest::hash_code(
  self : DiscoveryRequest,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn DiscoveryRequest::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__network : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"getNetwork", b"()Landroid/net/Network;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#getNetwork()>
pub fn DiscoveryRequest::network(
  self : DiscoveryRequest,
) -> @AndroidNet.Network? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__network.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidNet.Network::from_jobject(obj))
  }
}

///|
pub fn DiscoveryRequest::network_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__service_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"getServiceType", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#getServiceType()>
pub fn DiscoveryRequest::service_type(
  self : DiscoveryRequest,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__service_type.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn DiscoveryRequest::service_type_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"getSubtype", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#getSubtype()>
pub fn DiscoveryRequest::subtype(
  self : DiscoveryRequest,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__subtype.invoke_string_0(self.0)
  value
}

///|
pub fn DiscoveryRequest::subtype_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#toString()>
pub fn DiscoveryRequest::to_string_(
  self : DiscoveryRequest,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_discovery_request__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn DiscoveryRequest::to_string__available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_discovery_request__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/nsd/DiscoveryRequest", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/nsd/DiscoveryRequest#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] DiscoveryRequest::write_to_parcel(
  self : DiscoveryRequest,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_discovery_request__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn DiscoveryRequest::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] DiscoveryRequest::cast(
  obj : T,
) -> DiscoveryRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
