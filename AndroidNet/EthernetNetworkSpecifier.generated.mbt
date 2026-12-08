///|
/// A `NetworkSpecifier` used to identify ethernet interfaces.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier>
/// java: android.net.EthernetNetworkSpecifier
pub struct EthernetNetworkSpecifier(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EthernetNetworkSpecifier with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EthernetNetworkSpecifier with fn from_jobject(
  obj,
) {
  EthernetNetworkSpecifier(obj)
}

///|
pub impl @JniRuntime.JavaObject for EthernetNetworkSpecifier with fn static_class_name() {
  Some(b"android/net/EthernetNetworkSpecifier")
}

///|
pub impl Eq for EthernetNetworkSpecifier with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EthernetNetworkSpecifier with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EthernetNetworkSpecifier with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EthernetNetworkSpecifier with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EthernetNetworkSpecifier with Eq::{equal, not_equal}

///|
pub extend EthernetNetworkSpecifier with Hash::{hash_combine, hash}

///|
pub extend EthernetNetworkSpecifier with Show::{output, to_string}

///|
pub impl @debug.Debug for EthernetNetworkSpecifier with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EthernetNetworkSpecifier",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EthernetNetworkSpecifier with @debug.Debug::{to_repr}

///|
pub(open) trait IsEthernetNetworkSpecifier {
  fn as_ethernet_network_specifier(Self) -> EthernetNetworkSpecifier
}

///|
pub impl IsEthernetNetworkSpecifier for EthernetNetworkSpecifier with fn as_ethernet_network_specifier(
  self,
) {
  self
}

///|
pub extend EthernetNetworkSpecifier with IsEthernetNetworkSpecifier::{
  as_ethernet_network_specifier,
}

///|
pub impl IsNetworkSpecifier for EthernetNetworkSpecifier with fn as_network_specifier(
  self,
) {
  NetworkSpecifier::from_jobject(self.0)
}

///|
pub extend EthernetNetworkSpecifier with IsNetworkSpecifier::{
  as_network_specifier,
}

///|
pub impl @AndroidOs.IsParcelable for EthernetNetworkSpecifier with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend EthernetNetworkSpecifier with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for EthernetNetworkSpecifier with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EthernetNetworkSpecifier with @JavaLang.IsObject::{as_object}

///|
let f_ethernet_network_specifier__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/EthernetNetworkSpecifier", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/EthernetNetworkSpecifier;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#CREATOR>
pub fn EthernetNetworkSpecifier::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_ethernet_network_specifier__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn EthernetNetworkSpecifier::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__can_be_satisfied_by : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"canBeSatisfiedBy", b"(Landroid/net/NetworkSpecifier;)Z",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#canBeSatisfiedBy(android.net.NetworkSpecifier)>
pub fn[T : IsNetworkSpecifier] EthernetNetworkSpecifier::can_be_satisfied_by(
  self : EthernetNetworkSpecifier,
  other : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_network_specifier().as_jobject()
  }
  let value = m_ethernet_network_specifier__can_be_satisfied_by.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn EthernetNetworkSpecifier::can_be_satisfied_by_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"describeContents", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#describeContents()>
pub fn EthernetNetworkSpecifier::describe_contents(
  self : EthernetNetworkSpecifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ethernet_network_specifier__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn EthernetNetworkSpecifier::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] EthernetNetworkSpecifier::equals(
  self : EthernetNetworkSpecifier,
  o : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match o {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_ethernet_network_specifier__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn EthernetNetworkSpecifier::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#hashCode()>
pub fn EthernetNetworkSpecifier::hash_code(
  self : EthernetNetworkSpecifier,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ethernet_network_specifier__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn EthernetNetworkSpecifier::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__interface_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"getInterfaceName", b"()Ljava/lang/String;",
  false,
)

///|
/// Get the name of the ethernet interface the specifier refers to.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#getInterfaceName()>
pub fn EthernetNetworkSpecifier::interface_name(
  self : EthernetNetworkSpecifier,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ethernet_network_specifier__interface_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn EthernetNetworkSpecifier::interface_name_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Create a new EthernetNetworkSpecifier.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#EthernetNetworkSpecifier(java.lang.String)>
pub fn EthernetNetworkSpecifier::new(
  interface_name : String,
) -> EthernetNetworkSpecifier raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_ethernet_network_specifier__new.borrow_args(1)
  args.set_string(0, interface_name)
  let made = m_ethernet_network_specifier__new.invoke_new(args)
  args.drop_locals()
  m_ethernet_network_specifier__new.release_args()
  match made {
    Some(obj) => EthernetNetworkSpecifier::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      EthernetNetworkSpecifier::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn EthernetNetworkSpecifier::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#toString()>
pub fn EthernetNetworkSpecifier::to_string_(
  self : EthernetNetworkSpecifier,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_ethernet_network_specifier__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn EthernetNetworkSpecifier::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_ethernet_network_specifier__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/EthernetNetworkSpecifier", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/EthernetNetworkSpecifier#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] EthernetNetworkSpecifier::write_to_parcel(
  self : EthernetNetworkSpecifier,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_ethernet_network_specifier__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn EthernetNetworkSpecifier::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] EthernetNetworkSpecifier::cast(
  obj : T,
) -> EthernetNetworkSpecifier? {
  @JniRuntime.cast(obj.as_jobject())
}
