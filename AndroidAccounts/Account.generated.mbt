///|
/// java: android.accounts.Account
/// shell: name only
pub struct Account(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Account with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Account with fn from_jobject(obj) {
  Account(obj)
}

///|
pub impl @JniRuntime.JavaObject for Account with fn static_class_name() {
  Some(b"android/accounts/Account")
}

///|
pub impl Eq for Account with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Account with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Account with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Account with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Account with Eq::{equal, not_equal}

///|
pub extend Account with Hash::{hash_combine, hash}

///|
pub extend Account with Show::{output, to_string}

///|
pub impl @debug.Debug for Account with fn to_repr(self) {
  @debug.Repr::opaque_("Account", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Account with @debug.Debug::{to_repr}

///|
pub(open) trait IsAccount {
  fn as_account(Self) -> Account
}

///|
pub impl IsAccount for Account with fn as_account(self) {
  self
}

///|
pub extend Account with IsAccount::{as_account}
