///|
/// A parcelable class encapsulating other users' end to end encrypted contact key.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey>
/// java: android.provider.E2eeContactKeysManager$E2eeContactKey
pub struct E2eeContactKeysManager_E2eeContactKey(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeContactKey with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeContactKey with fn from_jobject(
  obj,
) {
  E2eeContactKeysManager_E2eeContactKey(obj)
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager_E2eeContactKey with fn static_class_name() {
  Some(b"android/provider/E2eeContactKeysManager$E2eeContactKey")
}

///|
pub impl Eq for E2eeContactKeysManager_E2eeContactKey with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for E2eeContactKeysManager_E2eeContactKey with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for E2eeContactKeysManager_E2eeContactKey with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with Eq::{equal, not_equal}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with Hash::{hash_combine, hash}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with Show::{output, to_string}

///|
pub impl @debug.Debug for E2eeContactKeysManager_E2eeContactKey with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "E2eeContactKeysManager_E2eeContactKey",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with @debug.Debug::{to_repr}

///|
pub(open) trait IsE2eeContactKeysManager_E2eeContactKey {
  fn as_e2ee_contact_keys_manager_e2ee_contact_key(Self) -> E2eeContactKeysManager_E2eeContactKey
}

///|
pub impl IsE2eeContactKeysManager_E2eeContactKey for E2eeContactKeysManager_E2eeContactKey with fn as_e2ee_contact_keys_manager_e2ee_contact_key(
  self,
) {
  self
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with IsE2eeContactKeysManager_E2eeContactKey::{
  as_e2ee_contact_keys_manager_e2ee_contact_key,
}

///|
pub impl @AndroidOs.IsParcelable for E2eeContactKeysManager_E2eeContactKey with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for E2eeContactKeysManager_E2eeContactKey with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend E2eeContactKeysManager_E2eeContactKey with @JavaLang.IsObject::{
  as_object,
}

///|
let f_e2ee_contact_keys_manager_e2ee_contact_key__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/provider/E2eeContactKeysManager$E2eeContactKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#CREATOR>
pub fn E2eeContactKeysManager_E2eeContactKey::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  match f_e2ee_contact_keys_manager_e2ee_contact_key__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::creator_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__account_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getAccountId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getAccountId()>
pub fn E2eeContactKeysManager_E2eeContactKey::account_id(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__account_id.invoke_string_0(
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
pub fn E2eeContactKeysManager_E2eeContactKey::account_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"describeContents",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#describeContents()>
pub fn E2eeContactKeysManager_E2eeContactKey::describe_contents(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::describe_contents_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__device_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getDeviceId", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getDeviceId()>
pub fn E2eeContactKeysManager_E2eeContactKey::device_id(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__device_id.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::device_id_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__display_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getDisplayName", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the display name for the contact.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getDisplayName()>
pub fn E2eeContactKeysManager_E2eeContactKey::display_name(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__display_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::display_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__email_address : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getEmailAddress",
  b"()Ljava/lang/String;", false,
)

///|
/// Gets the email address.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getEmailAddress()>
pub fn E2eeContactKeysManager_E2eeContactKey::email_address(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__email_address.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::email_address_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] E2eeContactKeysManager_E2eeContactKey::equals(
  self : E2eeContactKeysManager_E2eeContactKey,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::equals_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#hashCode()>
pub fn E2eeContactKeysManager_E2eeContactKey::hash_code(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::hash_code_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__key_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getKeyValue", b"()[B",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getKeyValue()>
pub fn E2eeContactKeysManager_E2eeContactKey::key_value(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__key_value.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::key_value_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__local_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getLocalVerificationState",
  b"()I", false,
)

///|
/// Gets the local verification state for the key, for instance QR-code based verification.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getLocalVerificationState()>
pub fn E2eeContactKeysManager_E2eeContactKey::local_verification_state(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__local_verification_state.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::local_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__owner_package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getOwnerPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getOwnerPackageName()>
pub fn E2eeContactKeysManager_E2eeContactKey::owner_package_name(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__owner_package_name.invoke_string_0(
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
pub fn E2eeContactKeysManager_E2eeContactKey::owner_package_name_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__phone_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getPhoneNumber", b"()Ljava/lang/String;",
  false,
)

///|
/// Gets the phone number as the user entered it.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getPhoneNumber()>
pub fn E2eeContactKeysManager_E2eeContactKey::phone_number(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__phone_number.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::phone_number_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__remote_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getRemoteVerificationState",
  b"()I", false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getRemoteVerificationState()>
pub fn E2eeContactKeysManager_E2eeContactKey::remote_verification_state(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__remote_verification_state.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::remote_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__time_updated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"getTimeUpdated", b"()J",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#getTimeUpdated()>
pub fn E2eeContactKeysManager_E2eeContactKey::time_updated(
  self : E2eeContactKeysManager_E2eeContactKey,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager_e2ee_contact_key__time_updated.invoke_i64_0(
    self.0,
  )
  value
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::time_updated_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager_e2ee_contact_key__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager$E2eeContactKey", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager.E2eeContactKey#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] E2eeContactKeysManager_E2eeContactKey::write_to_parcel(
  self : E2eeContactKeysManager_E2eeContactKey,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_e2ee_contact_keys_manager_e2ee_contact_key__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn E2eeContactKeysManager_E2eeContactKey::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] E2eeContactKeysManager_E2eeContactKey::cast(
  obj : T,
) -> E2eeContactKeysManager_E2eeContactKey? {
  @JniRuntime.cast(obj.as_jobject())
}
