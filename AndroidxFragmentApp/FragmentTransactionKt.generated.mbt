/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentTransactionKt>
/// java: androidx.fragment.app.FragmentTransactionKt
pub struct FragmentTransactionKt(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for FragmentTransactionKt with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for FragmentTransactionKt with from_jobject(obj) {
  FragmentTransactionKt(obj)
}

pub impl @JniRuntime.JavaObject for FragmentTransactionKt with static_class_name() {
  Some(b"androidx/fragment/app/FragmentTransactionKt")
}

pub impl Eq for FragmentTransactionKt with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for FragmentTransactionKt with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for FragmentTransactionKt with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend FragmentTransactionKt with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend FragmentTransactionKt with Eq::{equal, not_equal}

pub extend FragmentTransactionKt with Hash::{hash_combine, hash}

pub extend FragmentTransactionKt with Show::{output, to_string}

pub impl @debug.Debug for FragmentTransactionKt with to_repr(self) {
  @debug.Repr::opaque_("FragmentTransactionKt", @debug.Repr::literal(self.0.to_string()))
}

pub extend FragmentTransactionKt with @debug.Debug::{to_repr}

pub(open) trait IsFragmentTransactionKt {
  as_fragment_transaction_kt(Self) -> FragmentTransactionKt
}

pub impl IsFragmentTransactionKt for FragmentTransactionKt with as_fragment_transaction_kt(self) {
  self
}

pub extend FragmentTransactionKt with IsFragmentTransactionKt::{as_fragment_transaction_kt}

pub impl @JavaLang.IsObject for FragmentTransactionKt with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend FragmentTransactionKt with @JavaLang.IsObject::{as_object}

pub fn[T : @JniRuntime.JavaObject] FragmentTransactionKt::cast(obj : T) -> FragmentTransactionKt? {
  @JniRuntime.cast(obj.as_jobject())
}

