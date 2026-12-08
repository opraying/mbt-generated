///|
/// E2eeContactKeysManager provides access to the provider of end-to-end encryption contact keys.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager>
/// java: android.provider.E2eeContactKeysManager
pub struct E2eeContactKeysManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager with fn from_jobject(
  obj,
) {
  E2eeContactKeysManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for E2eeContactKeysManager with fn static_class_name() {
  Some(b"android/provider/E2eeContactKeysManager")
}

///|
pub impl Eq for E2eeContactKeysManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for E2eeContactKeysManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for E2eeContactKeysManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend E2eeContactKeysManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend E2eeContactKeysManager with Eq::{equal, not_equal}

///|
pub extend E2eeContactKeysManager with Hash::{hash_combine, hash}

///|
pub extend E2eeContactKeysManager with Show::{output, to_string}

///|
pub impl @debug.Debug for E2eeContactKeysManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "E2eeContactKeysManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend E2eeContactKeysManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsE2eeContactKeysManager {
  fn as_e2ee_contact_keys_manager(Self) -> E2eeContactKeysManager
}

///|
pub impl IsE2eeContactKeysManager for E2eeContactKeysManager with fn as_e2ee_contact_keys_manager(
  self,
) {
  self
}

///|
pub extend E2eeContactKeysManager with IsE2eeContactKeysManager::{
  as_e2ee_contact_keys_manager,
}

///|
pub impl @JavaLang.IsObject for E2eeContactKeysManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend E2eeContactKeysManager with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#VERIFICATION_STATE_UNVERIFIED>
pub const E2eeContactKeysManager_VERIFICATION_STATE_UNVERIFIED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#VERIFICATION_STATE_VERIFICATION_FAILED>
pub const E2eeContactKeysManager_VERIFICATION_STATE_VERIFICATION_FAILED : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#VERIFICATION_STATE_VERIFIED>
pub const E2eeContactKeysManager_VERIFICATION_STATE_VERIFIED : Int32 = 2

///|
let m_e2ee_contact_keys_manager__all_e2ee_self_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getAllE2eeSelfKeys", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all end-to-end encryption self key entries that belong to apps visible to the caller.
/// signature: ()Ljava/util/List<Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getAllE2eeSelfKeys()>
pub fn E2eeContactKeysManager::all_e2ee_self_keys(
  self : E2eeContactKeysManager,
) -> @JavaUtil.List[E2eeContactKeysManager_E2eeSelfKey] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager__all_e2ee_self_keys.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager::all_e2ee_self_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__get_all_e2ee_contact_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getAllE2eeContactKeys", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// Retrieves all end-to-end encryption contact key entries that belong to apps visible to the caller.
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/provider/E2eeContactKeysManager$E2eeContactKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getAllE2eeContactKeys(java.lang.String)>
pub fn E2eeContactKeysManager::get_all_e2ee_contact_keys(
  self : E2eeContactKeysManager,
  lookup_key : String,
) -> @JavaUtil.List[E2eeContactKeysManager_E2eeContactKey] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__get_all_e2ee_contact_keys.borrow_args(
    1,
  )
  args.set_string(0, lookup_key)
  let value = m_e2ee_contact_keys_manager__get_all_e2ee_contact_keys.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__get_all_e2ee_contact_keys.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager::get_all_e2ee_contact_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__get_e2ee_contact_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getE2eeContactKey", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/provider/E2eeContactKeysManager$E2eeContactKey;",
  false,
)

///|
/// Retrieves an end-to-end encryption contact key entry given the lookup key, device ID, accountId and inferred caller package name.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getE2eeContactKey(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn E2eeContactKeysManager::get_e2ee_contact_key(
  self : E2eeContactKeysManager,
  lookup_key : String,
  device_id : String,
  account_id : String,
) -> E2eeContactKeysManager_E2eeContactKey? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__get_e2ee_contact_key.borrow_args(3)
  args.set_string(0, lookup_key)
  args.set_string(1, device_id)
  args.set_string(2, account_id)
  let value = m_e2ee_contact_keys_manager__get_e2ee_contact_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__get_e2ee_contact_key.release_args()
  match value {
    None => None
    Some(obj) => Some(E2eeContactKeysManager_E2eeContactKey::from_jobject(obj))
  }
}

///|
pub fn E2eeContactKeysManager::get_e2ee_contact_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__get_e2ee_self_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getE2eeSelfKey", b"(Ljava/lang/String;Ljava/lang/String;)Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;",
  false,
)

///|
/// Returns an end-to-end encryption self key entry given the deviceId and the inferred package name of the caller.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getE2eeSelfKey(java.lang.String,%20java.lang.String)>
pub fn E2eeContactKeysManager::get_e2ee_self_key(
  self : E2eeContactKeysManager,
  device_id : String,
  account_id : String,
) -> E2eeContactKeysManager_E2eeSelfKey? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__get_e2ee_self_key.borrow_args(2)
  args.set_string(0, device_id)
  args.set_string(1, account_id)
  let value = m_e2ee_contact_keys_manager__get_e2ee_self_key.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__get_e2ee_self_key.release_args()
  match value {
    None => None
    Some(obj) => Some(E2eeContactKeysManager_E2eeSelfKey::from_jobject(obj))
  }
}

///|
pub fn E2eeContactKeysManager::get_e2ee_self_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__get_owner_e2ee_contact_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getOwnerE2eeContactKeys", b"(Ljava/lang/String;)Ljava/util/List;",
  false,
)

///|
/// Retrieves all end-to-end encryption contact key entries for a given lookupKey that belong to the caller app.
/// signature: (Ljava/lang/String;)Ljava/util/List<Landroid/provider/E2eeContactKeysManager$E2eeContactKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getOwnerE2eeContactKeys(java.lang.String)>
pub fn E2eeContactKeysManager::get_owner_e2ee_contact_keys(
  self : E2eeContactKeysManager,
  lookup_key : String,
) -> @JavaUtil.List[E2eeContactKeysManager_E2eeContactKey] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__get_owner_e2ee_contact_keys.borrow_args(
    1,
  )
  args.set_string(0, lookup_key)
  let value = m_e2ee_contact_keys_manager__get_owner_e2ee_contact_keys.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__get_owner_e2ee_contact_keys.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager::get_owner_e2ee_contact_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__max_key_size_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getMaxKeySizeBytes", b"()I", true,
)

///|
/// Maximum size of an end-to-end encryption contact key.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getMaxKeySizeBytes()>
pub fn E2eeContactKeysManager::max_key_size_bytes() -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager__max_key_size_bytes.invoke_static_i32_0()
  value
}

///|
pub fn E2eeContactKeysManager::max_key_size_bytes_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__owner_e2ee_self_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"getOwnerE2eeSelfKeys", b"()Ljava/util/List;",
  false,
)

///|
/// Returns all end-to-end encryption self key entries that are owned by the caller app.
/// signature: ()Ljava/util/List<Landroid/provider/E2eeContactKeysManager$E2eeSelfKey;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#getOwnerE2eeSelfKeys()>
pub fn E2eeContactKeysManager::owner_e2ee_self_keys(
  self : E2eeContactKeysManager,
) -> @JavaUtil.List[E2eeContactKeysManager_E2eeSelfKey] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_e2ee_contact_keys_manager__owner_e2ee_self_keys.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn E2eeContactKeysManager::owner_e2ee_self_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__remove_e2ee_contact_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"removeE2eeContactKey", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Removes an end-to-end encryption contact key entry that belongs to the caller app.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#removeE2eeContactKey(java.lang.String,%20java.lang.String,%20java.lang.String)>
pub fn E2eeContactKeysManager::remove_e2ee_contact_key(
  self : E2eeContactKeysManager,
  lookup_key : String,
  device_id : String,
  account_id : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__remove_e2ee_contact_key.borrow_args(3)
  args.set_string(0, lookup_key)
  args.set_string(1, device_id)
  args.set_string(2, account_id)
  let value = m_e2ee_contact_keys_manager__remove_e2ee_contact_key.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__remove_e2ee_contact_key.release_args()
  value
}

///|
pub fn E2eeContactKeysManager::remove_e2ee_contact_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__remove_e2ee_self_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"removeE2eeSelfKey", b"(Ljava/lang/String;Ljava/lang/String;)Z",
  false,
)

///|
/// Removes an end-to-end encryption self key entry given the deviceId and the inferred package name of the caller.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#removeE2eeSelfKey(java.lang.String,%20java.lang.String)>
pub fn E2eeContactKeysManager::remove_e2ee_self_key(
  self : E2eeContactKeysManager,
  device_id : String,
  account_id : String,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__remove_e2ee_self_key.borrow_args(2)
  args.set_string(0, device_id)
  args.set_string(1, account_id)
  let value = m_e2ee_contact_keys_manager__remove_e2ee_self_key.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__remove_e2ee_self_key.release_args()
  value
}

///|
pub fn E2eeContactKeysManager::remove_e2ee_self_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__update_e2ee_contact_key_local_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"updateE2eeContactKeyLocalVerificationState",
  b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z", false,
)

///|
/// Updates an end-to-end encryption contact key entry's local verification state that belongs to the caller app.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#updateE2eeContactKeyLocalVerificationState(java.lang.String,%20java.lang.String,%20java.lang.String,%20int)>
pub fn E2eeContactKeysManager::update_e2ee_contact_key_local_verification_state(
  self : E2eeContactKeysManager,
  lookup_key : String,
  device_id : String,
  account_id : String,
  local_verification_state : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__update_e2ee_contact_key_local_verification_state.borrow_args(
    4,
  )
  args.set_string(0, lookup_key)
  args.set_string(1, device_id)
  args.set_string(2, account_id)
  args.set_i32(3, local_verification_state)
  let value = m_e2ee_contact_keys_manager__update_e2ee_contact_key_local_verification_state.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__update_e2ee_contact_key_local_verification_state.release_args()
  value
}

///|
pub fn E2eeContactKeysManager::update_e2ee_contact_key_local_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__update_e2ee_contact_key_remote_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"updateE2eeContactKeyRemoteVerificationState",
  b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z", false,
)

///|
/// Updates an end-to-end encryption contact key entry's remote verification state that belongs to the caller app.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#updateE2eeContactKeyRemoteVerificationState(java.lang.String,%20java.lang.String,%20java.lang.String,%20int)>
pub fn E2eeContactKeysManager::update_e2ee_contact_key_remote_verification_state(
  self : E2eeContactKeysManager,
  lookup_key : String,
  device_id : String,
  account_id : String,
  remote_verification_state : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__update_e2ee_contact_key_remote_verification_state.borrow_args(
    4,
  )
  args.set_string(0, lookup_key)
  args.set_string(1, device_id)
  args.set_string(2, account_id)
  args.set_i32(3, remote_verification_state)
  let value = m_e2ee_contact_keys_manager__update_e2ee_contact_key_remote_verification_state.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__update_e2ee_contact_key_remote_verification_state.release_args()
  value
}

///|
pub fn E2eeContactKeysManager::update_e2ee_contact_key_remote_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__update_e2ee_self_key_remote_verification_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"updateE2eeSelfKeyRemoteVerificationState",
  b"(Ljava/lang/String;Ljava/lang/String;I)Z", false,
)

///|
/// Updates an end-to-end encryption self key entry's remote verification state.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#updateE2eeSelfKeyRemoteVerificationState(java.lang.String,%20java.lang.String,%20int)>
pub fn E2eeContactKeysManager::update_e2ee_self_key_remote_verification_state(
  self : E2eeContactKeysManager,
  device_id : String,
  account_id : String,
  remote_verification_state : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__update_e2ee_self_key_remote_verification_state.borrow_args(
    3,
  )
  args.set_string(0, device_id)
  args.set_string(1, account_id)
  args.set_i32(2, remote_verification_state)
  let value = m_e2ee_contact_keys_manager__update_e2ee_self_key_remote_verification_state.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__update_e2ee_self_key_remote_verification_state.release_args()
  value
}

///|
pub fn E2eeContactKeysManager::update_e2ee_self_key_remote_verification_state_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__update_or_insert_e2ee_contact_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"updateOrInsertE2eeContactKey", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V",
  false,
)

///|
/// Inserts a new entry into the end-to-end encryption contact keys table or updates one if it already exists.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#updateOrInsertE2eeContactKey(java.lang.String,%20java.lang.String,%20java.lang.String,%20byte[])>
pub fn E2eeContactKeysManager::update_or_insert_e2ee_contact_key(
  self : E2eeContactKeysManager,
  lookup_key : String,
  device_id : String,
  account_id : String,
  key_value : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__update_or_insert_e2ee_contact_key.borrow_args(
    4,
  )
  args.set_string(0, lookup_key)
  args.set_string(1, device_id)
  args.set_string(2, account_id)
  let held3 = key_value.as_jobject()
  args.set_obj(3, held3)
  m_e2ee_contact_keys_manager__update_or_insert_e2ee_contact_key.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__update_or_insert_e2ee_contact_key.release_args()
  @JniRuntime.keepalive(held3)
}

///|
pub fn E2eeContactKeysManager::update_or_insert_e2ee_contact_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_e2ee_contact_keys_manager__update_or_insert_e2ee_self_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/E2eeContactKeysManager", b"updateOrInsertE2eeSelfKey", b"(Ljava/lang/String;Ljava/lang/String;[B)Z",
  false,
)

///|
/// Inserts a new entry into the end-to-end encryption self keys table or updates one if it already exists.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/E2eeContactKeysManager#updateOrInsertE2eeSelfKey(java.lang.String,%20java.lang.String,%20byte[])>
pub fn E2eeContactKeysManager::update_or_insert_e2ee_self_key(
  self : E2eeContactKeysManager,
  device_id : String,
  account_id : String,
  key_value : @JniRuntime.JByteArray,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let args = m_e2ee_contact_keys_manager__update_or_insert_e2ee_self_key.borrow_args(
    3,
  )
  args.set_string(0, device_id)
  args.set_string(1, account_id)
  let held2 = key_value.as_jobject()
  args.set_obj(2, held2)
  let value = m_e2ee_contact_keys_manager__update_or_insert_e2ee_self_key.invoke_bool(
    self.0,
    args,
  )
  args.drop_locals()
  m_e2ee_contact_keys_manager__update_or_insert_e2ee_self_key.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
pub fn E2eeContactKeysManager::update_or_insert_e2ee_self_key_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] E2eeContactKeysManager::cast(
  obj : T,
) -> E2eeContactKeysManager? {
  @JniRuntime.cast(obj.as_jobject())
}
