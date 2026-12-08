///|
/// NetworkSpecifier object for cellular network request.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier>
/// java: android.net.TelephonyNetworkSpecifier
pub struct TelephonyNetworkSpecifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier with fn from_jobject(
  obj,
) {
  TelephonyNetworkSpecifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for TelephonyNetworkSpecifier with fn static_class_name() {
  Some(b"android/net/TelephonyNetworkSpecifier")
}

///|
pub impl Eq for TelephonyNetworkSpecifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TelephonyNetworkSpecifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TelephonyNetworkSpecifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TelephonyNetworkSpecifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TelephonyNetworkSpecifier with Eq::{equal, not_equal}

///|
pub extend TelephonyNetworkSpecifier with Hash::{hash_combine, hash}

///|
pub extend TelephonyNetworkSpecifier with Show::{output, to_string}

///|
pub impl @debug.Debug for TelephonyNetworkSpecifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TelephonyNetworkSpecifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TelephonyNetworkSpecifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsTelephonyNetworkSpecifier {
  fn as_telephony_network_specifier(Self) -> TelephonyNetworkSpecifier
}

///|
pub impl IsTelephonyNetworkSpecifier for TelephonyNetworkSpecifier with fn as_telephony_network_specifier(
  self,
) {
  self
}

///|
pub extend TelephonyNetworkSpecifier with IsTelephonyNetworkSpecifier::{
  as_telephony_network_specifier,
}

///|
pub impl IsNetworkSpecifier for TelephonyNetworkSpecifier with fn as_network_specifier(
  self,
) {
  NetworkSpecifier::from_jobject(self.0)
}

///|
pub extend TelephonyNetworkSpecifier with IsNetworkSpecifier::{
  as_network_specifier,
}

///|
pub impl @AndroidOs.IsParcelable for TelephonyNetworkSpecifier with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend TelephonyNetworkSpecifier with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for TelephonyNetworkSpecifier with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TelephonyNetworkSpecifier with @JavaLang.IsObject::{as_object}

///|
let f_telephony_network_specifier__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/TelephonyNetworkSpecifier;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#CREATOR>
pub fn TelephonyNetworkSpecifier::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_telephony_network_specifier__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn TelephonyNetworkSpecifier::creator_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"describeContents", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#describeContents()>
pub fn TelephonyNetworkSpecifier::describe_contents(
  self : TelephonyNetworkSpecifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TelephonyNetworkSpecifier::describe_contents_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] TelephonyNetworkSpecifier::equals(
  self : TelephonyNetworkSpecifier,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_telephony_network_specifier__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn TelephonyNetworkSpecifier::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#hashCode()>
pub fn TelephonyNetworkSpecifier::hash_code(
  self : TelephonyNetworkSpecifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn TelephonyNetworkSpecifier::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__subscription_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"getSubscriptionId", b"()I", false,
)

///|
/// Return the subscription Id of current TelephonyNetworkSpecifier object.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#getSubscriptionId()>
pub fn TelephonyNetworkSpecifier::subscription_id(
  self : TelephonyNetworkSpecifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier__subscription_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn TelephonyNetworkSpecifier::subscription_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#toString()>
pub fn TelephonyNetworkSpecifier::to_string_(
  self : TelephonyNetworkSpecifier,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_telephony_network_specifier__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn TelephonyNetworkSpecifier::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_telephony_network_specifier__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/TelephonyNetworkSpecifier", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/TelephonyNetworkSpecifier#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] TelephonyNetworkSpecifier::write_to_parcel(
  self : TelephonyNetworkSpecifier,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_telephony_network_specifier__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn TelephonyNetworkSpecifier::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] TelephonyNetworkSpecifier::cast(
  obj : T,
) -> TelephonyNetworkSpecifier? {
  @JniRuntime.cast(obj.as_jobject())
}
