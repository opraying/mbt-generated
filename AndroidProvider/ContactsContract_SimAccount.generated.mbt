///|
/// A parcelable class encapsulating account data for contacts that originate from a SIM card.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount>
/// java: android.provider.ContactsContract$SimAccount
pub struct ContactsContract_SimAccount(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimAccount with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimAccount with fn from_jobject(
  obj,
) {
  ContactsContract_SimAccount(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContactsContract_SimAccount with fn static_class_name() {
  Some(b"android/provider/ContactsContract$SimAccount")
}

///|
pub impl Eq for ContactsContract_SimAccount with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContactsContract_SimAccount with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContactsContract_SimAccount with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContactsContract_SimAccount with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContactsContract_SimAccount with Eq::{equal, not_equal}

///|
pub extend ContactsContract_SimAccount with Hash::{hash_combine, hash}

///|
pub extend ContactsContract_SimAccount with Show::{output, to_string}

///|
pub impl @debug.Debug for ContactsContract_SimAccount with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContactsContract_SimAccount",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContactsContract_SimAccount with @debug.Debug::{to_repr}

///|
pub(open) trait IsContactsContract_SimAccount {
  fn as_contacts_contract_sim_account(Self) -> ContactsContract_SimAccount
}

///|
pub impl IsContactsContract_SimAccount for ContactsContract_SimAccount with fn as_contacts_contract_sim_account(
  self,
) {
  self
}

///|
pub extend ContactsContract_SimAccount with IsContactsContract_SimAccount::{
  as_contacts_contract_sim_account,
}

///|
pub impl @AndroidOs.IsParcelable for ContactsContract_SimAccount with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend ContactsContract_SimAccount with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for ContactsContract_SimAccount with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContactsContract_SimAccount with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#ADN_EF_TYPE>
pub const ContactsContract_SimAccount_ADN_EF_TYPE : Int32 = 1

///|
let f_contacts_contract_sim_account__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/provider/ContactsContract$SimAccount", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/provider/ContactsContract$SimAccount;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#CREATOR>
pub fn ContactsContract_SimAccount::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  match f_contacts_contract_sim_account__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
pub fn ContactsContract_SimAccount::creator_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#FDN_EF_TYPE>
pub const ContactsContract_SimAccount_FDN_EF_TYPE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#SDN_EF_TYPE>
pub const ContactsContract_SimAccount_SDN_EF_TYPE : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#UNKNOWN_EF_TYPE>
pub const ContactsContract_SimAccount_UNKNOWN_EF_TYPE : Int32 = 0

///|
let m_contacts_contract_sim_account__account_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"getAccountName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#getAccountName()>
pub fn ContactsContract_SimAccount::account_name(
  self : ContactsContract_SimAccount,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__account_name.invoke_string_0(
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
pub fn ContactsContract_SimAccount::account_name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__account_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"getAccountType", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#getAccountType()>
pub fn ContactsContract_SimAccount::account_type(
  self : ContactsContract_SimAccount,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__account_type.invoke_string_0(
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
pub fn ContactsContract_SimAccount::account_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"describeContents", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#describeContents()>
pub fn ContactsContract_SimAccount::describe_contents(
  self : ContactsContract_SimAccount,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ContactsContract_SimAccount::describe_contents_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__ef_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"getEfType", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#getEfType()>
pub fn ContactsContract_SimAccount::ef_type(
  self : ContactsContract_SimAccount,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__ef_type.invoke_i32_0(self.0)
  value
}

///|
pub fn ContactsContract_SimAccount::ef_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ContactsContract_SimAccount::equals(
  self : ContactsContract_SimAccount,
  obj : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
pub fn ContactsContract_SimAccount::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#hashCode()>
pub fn ContactsContract_SimAccount::hash_code(
  self : ContactsContract_SimAccount,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn ContactsContract_SimAccount::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__sim_slot_index : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"getSimSlotIndex", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#getSimSlotIndex()>
pub fn ContactsContract_SimAccount::sim_slot_index(
  self : ContactsContract_SimAccount,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_contacts_contract_sim_account__sim_slot_index.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn ContactsContract_SimAccount::sim_slot_index_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_contacts_contract_sim_account__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/provider/ContactsContract$SimAccount", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/provider/ContactsContract.SimAccount#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] ContactsContract_SimAccount::write_to_parcel(
  self : ContactsContract_SimAccount,
  dest : T,
  flags : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_contacts_contract_sim_account__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn ContactsContract_SimAccount::write_to_parcel_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] ContactsContract_SimAccount::cast(
  obj : T,
) -> ContactsContract_SimAccount? {
  @JniRuntime.cast(obj.as_jobject())
}
