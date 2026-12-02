/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AccountIdentifiers>
/// java: com.android.billingclient.api.AccountIdentifiers
pub struct AccountIdentifiers {
  priv obj : @JniRuntime.JObject
}

pub impl @JniRuntime.JavaObject for AccountIdentifiers with as_jobject(self) {
  self.obj
}

pub impl @JniRuntime.JavaObject for AccountIdentifiers with from_jobject(obj) {
  { obj, }
}

pub impl @JniRuntime.JavaObject for AccountIdentifiers with static_class_name() {
  Some(b"com/android/billingclient/api/AccountIdentifiers")
}

pub impl Eq for AccountIdentifiers with equal(self, other) {
  self.obj == other.obj
}

pub impl Hash for AccountIdentifiers with hash_combine(self, hasher) {
  hasher.combine_int(self.obj.hash())
}

pub impl Show for AccountIdentifiers with output(self, logger) {
  logger.write_string(self.obj.to_string())
}

pub extend AccountIdentifiers with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name}

pub extend AccountIdentifiers with Eq::{equal, not_equal}

pub extend AccountIdentifiers with Hash::{hash_combine, hash}

pub extend AccountIdentifiers with Show::{output, to_string}

pub impl @debug.Debug for AccountIdentifiers with to_repr(self) {
  @debug.Repr::opaque_("AccountIdentifiers", @debug.Repr::literal(self.obj.to_string()))
}

pub extend AccountIdentifiers with @debug.Debug::{to_repr}

pub(open) trait IsAccountIdentifiers {
  as_account_identifiers(Self) -> AccountIdentifiers
}

pub impl IsAccountIdentifiers for AccountIdentifiers with as_account_identifiers(self) {
  self
}

pub extend AccountIdentifiers with IsAccountIdentifiers::{as_account_identifiers}

pub impl @JavaLang.IsObject for AccountIdentifiers with as_object(self) {
  @JavaLang.Object::from_jobject(self.obj)
}

pub extend AccountIdentifiers with @JavaLang.IsObject::{as_object}

let m_account_identifiers_get_obfuscated_account_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/AccountIdentifiers", b"getObfuscatedAccountId", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AccountIdentifiers#getObfuscatedAccountId()>
pub fn AccountIdentifiers::get_obfuscated_account_id(self : AccountIdentifiers) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_account_identifiers_get_obfuscated_account_id.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

let m_account_identifiers_get_obfuscated_profile_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"com/android/billingclient/api/AccountIdentifiers", b"getObfuscatedProfileId", b"()Ljava/lang/String;", false)
/// Docs: <https://developer.android.com/reference/com/android/billingclient/api/AccountIdentifiers#getObfuscatedProfileId()>
pub fn AccountIdentifiers::get_obfuscated_profile_id(self : AccountIdentifiers) -> String? {
  let args = @JniRuntime.Args::make(0)
  let value = m_account_identifiers_get_obfuscated_profile_id.invoke_obj(self.obj, args)
  match value {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

pub fn[T : @JniRuntime.JavaObject] AccountIdentifiers::cast(obj : T) -> AccountIdentifiers? {
  @JniRuntime.cast(obj.as_jobject())
}

