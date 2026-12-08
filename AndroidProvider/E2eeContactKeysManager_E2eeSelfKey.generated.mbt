///|
/// A parcelable class encapsulating self end to end encrypted contact key.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey>
/// java: android.provider.E2eeContactKeysManager$E2eeSelfKey
pub struct E2eeContactKeysManager_E2eeSelfKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeSelfKey with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeSelfKey with fn from_jobject(
  obj,
) {
  E2eeContactKeysManager_E2eeSelfKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeSelfKey with fn static_class_name() {
  Some(b"android/provider/E2eeContactKeysManager$E2eeSelfKey")
}

///|
pub impl Eq for E2eeContactKeysManager_E2eeSelfKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for E2eeContactKeysManager_E2eeSelfKey with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for E2eeContactKeysManager_E2eeSelfKey with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with Eq::{equal, not_equal}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with Hash::{hash_combine, hash}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with Show::{output, to_string}

///|
pub impl @debug.Debug for E2eeContactKeysManager_E2eeSelfKey with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "E2eeContactKeysManager_E2eeSelfKey",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsE2eeContactKeysManager_E2eeSelfKey {
  fn as_e2ee_contact_keys_manager_e2ee_self_key(Self) -> E2eeContactKeysManager_E2eeSelfKey
}

///|
pub impl IsE2eeContactKeysManager_E2eeSelfKey for E2eeContactKeysManager_E2eeSelfKey with fn as_e2ee_contact_keys_manager_e2ee_self_key(
  self,
) {
  self
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with IsE2eeContactKeysManager_E2eeSelfKey::{
  as_e2ee_contact_keys_manager_e2ee_self_key,
}

///|
pub impl @AndroidOs.IsParcelable for E2eeContactKeysManager_E2eeSelfKey with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for E2eeContactKeysManager_E2eeSelfKey with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend E2eeContactKeysManager_E2eeSelfKey with @JavaLang.IsObject::{
  as_object,
}

///|
let f_e2ee_contact_keys_manager_e2ee_self_key__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#CREATOR>
pub fn E2eeContactKeysManager_E2eeSelfKey::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_e2ee_contact_keys_manager_e2ee_self_key__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__account_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getAccountId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getAccountId()>
pub fn E2eeContactKeysManager_E2eeSelfKey::account_id(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__account_id.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::account_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"describeContents", b"()I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#describeContents()>
pub fn E2eeContactKeysManager_E2eeSelfKey::describe_contents(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getDeviceId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getDeviceId()>
pub fn E2eeContactKeysManager_E2eeSelfKey::device_id(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__device_id.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::device_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] E2eeContactKeysManager_E2eeSelfKey::equals(
  self : E2eeContactKeysManager_E2eeSelfKey,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"hashCode", b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#hashCode()>
pub fn E2eeContactKeysManager_E2eeSelfKey::hash_code(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__key_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getKeyValue", b"()[B",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getKeyValue()>
pub fn E2eeContactKeysManager_E2eeSelfKey::key_value(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__key_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::key_value_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__owner_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getOwnerPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getOwnerPackageName()>
pub fn E2eeContactKeysManager_E2eeSelfKey::owner_package_name(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__owner_package_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::owner_package_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__remote_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getRemoteVerificationState",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getRemoteVerificationState()>
pub fn E2eeContactKeysManager_E2eeSelfKey::remote_verification_state(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__remote_verification_state.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::remote_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__time_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"getTimeUpdated", b"()J",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#getTimeUpdated()>
pub fn E2eeContactKeysManager_E2eeSelfKey::time_updated(
  self : E2eeContactKeysManager_E2eeSelfKey,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_self_key__time_updated.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::time_updated_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_self_key__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeSelfKey", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeSelfKey#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] E2eeContactKeysManager_E2eeSelfKey::write_to_parcel(
  self : E2eeContactKeysManager_E2eeSelfKey,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_e2ee_contact_keys_manager_e2ee_self_key__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn E2eeContactKeysManager_E2eeSelfKey::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] E2eeContactKeysManager_E2eeSelfKey::cast(
  obj : T,
) -> E2eeContactKeysManager_E2eeSelfKey? {
  @JniRuntime.cast(obj.as_jobject())
}
