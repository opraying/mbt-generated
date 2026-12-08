///|
/// Describes the status of a network interface.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo>
/// java: android.net.NetworkInfo
pub struct NetworkInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for NetworkInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo with fn from_jobject(obj) {
  NetworkInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for NetworkInfo with fn static_class_name() {
  Some(b"android/net/NetworkInfo")
}

///|
pub impl Eq for NetworkInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for NetworkInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for NetworkInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend NetworkInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend NetworkInfo with Eq::{equal, not_equal}

///|
pub extend NetworkInfo with Hash::{hash_combine, hash}

///|
pub extend NetworkInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for NetworkInfo with fn to_repr(self) {
  @debug.Repr::opaque_("NetworkInfo", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend NetworkInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsNetworkInfo {
  fn as_network_info(Self) -> NetworkInfo
}

///|
pub impl IsNetworkInfo for NetworkInfo with fn as_network_info(self) {
  self
}

///|
pub extend NetworkInfo with IsNetworkInfo::{as_network_info}

///|
pub impl @AndroidOs.IsParcelable for NetworkInfo with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend NetworkInfo with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for NetworkInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend NetworkInfo with @JavaLang.IsObject::{as_object}

///|
let f_network_info__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/NetworkInfo", b"CREATOR", b"Landroid/os/Parcelable$Creator;", true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/NetworkInfo;>;
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#CREATOR>
pub fn NetworkInfo::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_network_info__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_network_info__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#describeContents()>
pub fn NetworkInfo::describe_contents(self : NetworkInfo) -> Int32 {
  let value = m_network_info__describe_contents.invoke_i32_0(self.0)
  value
}

///|
let m_network_info__detailed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getDetailedState", b"()Landroid/net/NetworkInfo$DetailedState;",
  false,
)

///|
/// Reports the current fine-grained state of the network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getDetailedState()>
pub fn NetworkInfo::detailed_state(
  self : NetworkInfo,
) -> NetworkInfo_DetailedState {
  let value = m_network_info__detailed_state.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      NetworkInfo_DetailedState::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => NetworkInfo_DetailedState::from_jobject(obj)
  }
}

///|
let m_network_info__extra_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getExtraInfo", b"()Ljava/lang/String;", false,
)

///|
/// Report the extra information about the network state, if any was provided by the lower networking layers.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getExtraInfo()>
pub fn NetworkInfo::extra_info(self : NetworkInfo) -> String? {
  let value = m_network_info__extra_info.invoke_string_0(self.0)
  value
}

///|
let m_network_info__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getType", b"()I", false,
)

///|
/// Reports the type of network to which the info in this `NetworkInfo` pertains.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getType()>
pub fn NetworkInfo::get_type(self : NetworkInfo) -> Int32 {
  let value = m_network_info__get_type.invoke_i32_0(self.0)
  value
}

///|
let m_network_info__is_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"isAvailable", b"()Z", false,
)

///|
/// Indicates whether network connectivity is possible.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#isAvailable()>
pub fn NetworkInfo::is_available(self : NetworkInfo) -> Bool {
  let value = m_network_info__is_available.invoke_bool_0(self.0)
  value
}

///|
let m_network_info__is_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"isConnected", b"()Z", false,
)

///|
/// Indicates whether network connectivity exists and it is possible to establish connections and pass data.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#isConnected()>
pub fn NetworkInfo::is_connected(self : NetworkInfo) -> Bool {
  let value = m_network_info__is_connected.invoke_bool_0(self.0)
  value
}

///|
let m_network_info__is_connected_or_connecting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"isConnectedOrConnecting", b"()Z", false,
)

///|
/// Indicates whether network connectivity exists or is in the process of being established.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#isConnectedOrConnecting()>
pub fn NetworkInfo::is_connected_or_connecting(self : NetworkInfo) -> Bool {
  let value = m_network_info__is_connected_or_connecting.invoke_bool_0(self.0)
  value
}

///|
let m_network_info__is_failover : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"isFailover", b"()Z", false,
)

///|
/// Indicates whether the current attempt to connect to the network resulted from the ConnectivityManager trying to fail over to this network following a disconnect from another network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#isFailover()>
pub fn NetworkInfo::is_failover(self : NetworkInfo) -> Bool {
  let value = m_network_info__is_failover.invoke_bool_0(self.0)
  value
}

///|
let m_network_info__is_roaming : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"isRoaming", b"()Z", false,
)

///|
/// Indicates whether the device is currently roaming on this network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#isRoaming()>
pub fn NetworkInfo::is_roaming(self : NetworkInfo) -> Bool {
  let value = m_network_info__is_roaming.invoke_bool_0(self.0)
  value
}

///|
let m_network_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"<init>", b"(IILjava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Create a new instance of NetworkInfo.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#NetworkInfo(int,%20int,%20java.lang.String,%20java.lang.String)>
pub fn NetworkInfo::new(
  type_ : Int32,
  subtype : Int32,
  type_name : String?,
  subtype_name : String?,
) -> NetworkInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_network_info__new.borrow_args(4)
  args.set_i32(0, type_)
  args.set_i32(1, subtype)
  args.set_string_opt(2, type_name)
  args.set_string_opt(3, subtype_name)
  let made = m_network_info__new.invoke_new(args)
  args.drop_locals()
  m_network_info__new.release_args()
  match made {
    Some(obj) => NetworkInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      NetworkInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn NetworkInfo::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_info__reason : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getReason", b"()Ljava/lang/String;", false,
)

///|
/// Report the reason an attempt to establish connectivity failed, if one is available.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getReason()>
pub fn NetworkInfo::reason(self : NetworkInfo) -> String? {
  let value = m_network_info__reason.invoke_string_0(self.0)
  value
}

///|
let m_network_info__set_detailed_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"setDetailedState", b"(Landroid/net/NetworkInfo$DetailedState;Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Sets the fine-grained state of the network.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#setDetailedState(android.net.NetworkInfo.DetailedState,%20java.lang.String,%20java.lang.String)>
pub fn[T : IsNetworkInfo_DetailedState] NetworkInfo::set_detailed_state(
  self : NetworkInfo,
  detailed_state : T,
  reason : String?,
  extra_info : String?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let args = m_network_info__set_detailed_state.borrow_args(3)
  let held0 = detailed_state.as_network_info_detailed_state().as_jobject()
  args.set_obj(0, held0)
  args.set_string_opt(1, reason)
  args.set_string_opt(2, extra_info)
  m_network_info__set_detailed_state.invoke_void(self.0, args)
  args.drop_locals()
  m_network_info__set_detailed_state.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn NetworkInfo::set_detailed_state_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_network_info__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getState", b"()Landroid/net/NetworkInfo$State;",
  false,
)

///|
/// Reports the current coarse-grained state of the network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getState()>
pub fn NetworkInfo::state(self : NetworkInfo) -> NetworkInfo_State? {
  let value = m_network_info__state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(NetworkInfo_State::from_jobject(obj))
  }
}

///|
let m_network_info__subtype : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getSubtype", b"()I", false,
)

///|
/// Return a network-type-specific integer describing the subtype of the network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getSubtype()>
pub fn NetworkInfo::subtype(self : NetworkInfo) -> Int32 {
  let value = m_network_info__subtype.invoke_i32_0(self.0)
  value
}

///|
let m_network_info__subtype_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getSubtypeName", b"()Ljava/lang/String;", false,
)

///|
/// Return a human-readable name describing the subtype of the network.
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getSubtypeName()>
pub fn NetworkInfo::subtype_name(self : NetworkInfo) -> String? {
  let value = m_network_info__subtype_name.invoke_string_0(self.0)
  value
}

///|
let m_network_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#toString()>
pub fn NetworkInfo::to_string_(self : NetworkInfo) -> String? {
  let value = m_network_info__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_network_info__type_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"getTypeName", b"()Ljava/lang/String;", false,
)

///|
/// Return a human-readable name describe the type of the network, for example "WIFI" or "MOBILE".
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#getTypeName()>
pub fn NetworkInfo::type_name(self : NetworkInfo) -> String? {
  let value = m_network_info__type_name.invoke_string_0(self.0)
  value
}

///|
let m_network_info__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/NetworkInfo", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/net/NetworkInfo#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] NetworkInfo::write_to_parcel(
  self : NetworkInfo,
  dest : T,
  flags : Int32,
) -> Unit {
  m_network_info__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] NetworkInfo::cast(obj : T) -> NetworkInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
