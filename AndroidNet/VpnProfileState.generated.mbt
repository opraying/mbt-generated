///|
/// Describe the state of VPN.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState>
/// java: android.net.VpnProfileState
pub struct VpnProfileState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for VpnProfileState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for VpnProfileState with fn from_jobject(obj) {
  VpnProfileState(obj)
}

///|
pub impl @JniRuntime.JavaObject for VpnProfileState with fn static_class_name() {
  Some(b"android/net/VpnProfileState")
}

///|
pub impl Eq for VpnProfileState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for VpnProfileState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for VpnProfileState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend VpnProfileState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend VpnProfileState with Eq::{equal, not_equal}

///|
pub extend VpnProfileState with Hash::{hash_combine, hash}

///|
pub extend VpnProfileState with Show::{output, to_string}

///|
pub impl @debug.Debug for VpnProfileState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "VpnProfileState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend VpnProfileState with @debug.Debug::{to_repr}

///|
pub(open) trait IsVpnProfileState {
  fn as_vpn_profile_state(Self) -> VpnProfileState
}

///|
pub impl IsVpnProfileState for VpnProfileState with fn as_vpn_profile_state(
  self,
) {
  self
}

///|
pub extend VpnProfileState with IsVpnProfileState::{as_vpn_profile_state}

///|
pub impl @AndroidOs.IsParcelable for VpnProfileState with fn as_parcelable(self) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend VpnProfileState with @AndroidOs.IsParcelable::{as_parcelable}

///|
pub impl @JavaLang.IsObject for VpnProfileState with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend VpnProfileState with @JavaLang.IsObject::{as_object}

///|
let f_vpn_profile_state__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/net/VpnProfileState", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/net/VpnProfileState;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#CREATOR>
pub fn VpnProfileState::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  match f_vpn_profile_state__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn VpnProfileState::creator_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#STATE_CONNECTED>
pub const VpnProfileState_STATE_CONNECTED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#STATE_CONNECTING>
pub const VpnProfileState_STATE_CONNECTING : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#STATE_DISCONNECTED>
pub const VpnProfileState_STATE_DISCONNECTED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#STATE_FAILED>
pub const VpnProfileState_STATE_FAILED : Int32 = 3

///|
let m_vpn_profile_state__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"describeContents", b"()I", false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#describeContents()>
pub fn VpnProfileState::describe_contents(
  self : VpnProfileState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__describe_contents.invoke_i32_0(self.0)
  value
}

///|
pub fn VpnProfileState::describe_contents_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] VpnProfileState::equals(
  self : VpnProfileState,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_vpn_profile_state__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn VpnProfileState::equals_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"hashCode", b"()I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#hashCode()>
pub fn VpnProfileState::hash_code(
  self : VpnProfileState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn VpnProfileState::hash_code_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__is_always_on : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"isAlwaysOn", b"()Z", false,
)

///|
/// Returns the always-on status of the PlatformVpnProfile.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#isAlwaysOn()>
pub fn VpnProfileState::is_always_on(
  self : VpnProfileState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__is_always_on.invoke_bool_0(self.0)
  value
}

///|
pub fn VpnProfileState::is_always_on_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__is_lockdown_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"isLockdownEnabled", b"()Z", false,
)

///|
/// Returns the lockdown mode status of the PlatformVpnProfile.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#isLockdownEnabled()>
pub fn VpnProfileState::is_lockdown_enabled(
  self : VpnProfileState,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__is_lockdown_enabled.invoke_bool_0(self.0)
  value
}

///|
pub fn VpnProfileState::is_lockdown_enabled_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"<init>", b"(ILjava/lang/String;ZZ)V", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#VpnProfileState(int,%20java.lang.String,%20boolean,%20boolean)>
pub fn VpnProfileState::new(
  state : Int32,
  session_key : String?,
  always_on : Bool,
  lockdown : Bool,
) -> VpnProfileState raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_vpn_profile_state__new.borrow_args(4)
  args.set_i32(0, state)
  args.set_string_opt(1, session_key)
  args.set_bool(2, always_on)
  args.set_bool(3, lockdown)
  let made = m_vpn_profile_state__new.invoke_new(args)
  args.drop_locals()
  m_vpn_profile_state__new.release_args()
  match made {
    Some(obj) => VpnProfileState::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      VpnProfileState::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn VpnProfileState::new_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"getSessionId", b"()Ljava/lang/String;", false,
)

///|
/// Retrieves the Session Key
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#getSessionId()>
pub fn VpnProfileState::session_id(
  self : VpnProfileState,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__session_id.invoke_string_0(self.0)
  value
}

///|
pub fn VpnProfileState::session_id_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"getState", b"()I", false,
)

///|
/// Returns the state of the Platform VPN
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#getState()>
pub fn VpnProfileState::state(
  self : VpnProfileState,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__state.invoke_i32_0(self.0)
  value
}

///|
pub fn VpnProfileState::state_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#toString()>
pub fn VpnProfileState::to_string_(
  self : VpnProfileState,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_vpn_profile_state__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn VpnProfileState::to_string__available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_vpn_profile_state__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/VpnProfileState", b"writeToParcel", b"(Landroid/os/Parcel;I)V", false,
)

///|
/// Implement the Parcelable interface
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/net/VpnProfileState#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] VpnProfileState::write_to_parcel(
  self : VpnProfileState,
  out : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_vpn_profile_state__write_to_parcel.invoke_void_obj_i32(
    self.0,
    out.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn VpnProfileState::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] VpnProfileState::cast(
  obj : T,
) -> VpnProfileState? {
  @JniRuntime.cast(obj.as_jobject())
}
