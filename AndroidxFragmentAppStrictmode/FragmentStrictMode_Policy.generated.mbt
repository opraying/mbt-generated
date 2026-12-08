///|
/// java: androidx.fragment.app.strictmode.FragmentStrictMode$Policy
/// shell: name only
pub struct FragmentStrictMode_Policy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentStrictMode_Policy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentStrictMode_Policy with fn from_jobject(
  obj,
) {
  FragmentStrictMode_Policy(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentStrictMode_Policy with fn static_class_name() {
  Some(b"androidx/fragment/app/strictmode/FragmentStrictMode$Policy")
}

///|
pub impl Eq for FragmentStrictMode_Policy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentStrictMode_Policy with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentStrictMode_Policy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentStrictMode_Policy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentStrictMode_Policy with Eq::{equal, not_equal}

///|
pub extend FragmentStrictMode_Policy with Hash::{hash_combine, hash}

///|
pub extend FragmentStrictMode_Policy with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentStrictMode_Policy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentStrictMode_Policy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentStrictMode_Policy with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentStrictMode_Policy {
  fn as_fragment_strict_mode_policy(Self) -> FragmentStrictMode_Policy
}

///|
pub impl IsFragmentStrictMode_Policy for FragmentStrictMode_Policy with fn as_fragment_strict_mode_policy(
  self,
) {
  self
}

///|
pub extend FragmentStrictMode_Policy with IsFragmentStrictMode_Policy::{
  as_fragment_strict_mode_policy,
}
