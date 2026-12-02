/// java: android.accounts.Account
/// shell: name only
pub struct Account(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Account with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Account with from_jobject(obj) {
  Account(obj)
}

pub impl @JniRuntime.JavaObject for Account with static_class_name() {
  Some(b"android/accounts/Account")
}

pub impl Eq for Account with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Account with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Account with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Account with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Account with Eq::{equal, not_equal}

pub extend Account with Hash::{hash_combine, hash}

pub extend Account with Show::{output, to_string}

pub impl @debug.Debug for Account with to_repr(self) {
  @debug.Repr::opaque_("Account", @debug.Repr::literal(self.0.to_string()))
}

pub extend Account with @debug.Debug::{to_repr}

pub(open) trait IsAccount {
  as_account(Self) -> Account
}

pub impl IsAccount for Account with as_account(self) {
  self
}

pub extend Account with IsAccount::{as_account}

