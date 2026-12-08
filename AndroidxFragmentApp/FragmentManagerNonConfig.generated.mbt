///|
/// FragmentManagerNonConfig stores the retained instance fragments across activity recreation events.
/// Docs: <https://developer.android.com/reference/androidx/fragment/app/FragmentManagerNonConfig>
/// java: androidx.fragment.app.FragmentManagerNonConfig
pub struct FragmentManagerNonConfig(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FragmentManagerNonConfig with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FragmentManagerNonConfig with fn from_jobject(
  obj,
) {
  FragmentManagerNonConfig(obj)
}

///|
pub impl @JniRuntime.JavaObject for FragmentManagerNonConfig with fn static_class_name() {
  Some(b"androidx/fragment/app/FragmentManagerNonConfig")
}

///|
pub impl Eq for FragmentManagerNonConfig with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FragmentManagerNonConfig with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FragmentManagerNonConfig with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FragmentManagerNonConfig with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FragmentManagerNonConfig with Eq::{equal, not_equal}

///|
pub extend FragmentManagerNonConfig with Hash::{hash_combine, hash}

///|
pub extend FragmentManagerNonConfig with Show::{output, to_string}

///|
pub impl @debug.Debug for FragmentManagerNonConfig with fn to_repr(self) {
  @debug.Repr::opaque_(
    "FragmentManagerNonConfig",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend FragmentManagerNonConfig with @debug.Debug::{to_repr}

///|
pub(open) trait IsFragmentManagerNonConfig {
  fn as_fragment_manager_non_config(Self) -> FragmentManagerNonConfig
}

///|
pub impl IsFragmentManagerNonConfig for FragmentManagerNonConfig with fn as_fragment_manager_non_config(
  self,
) {
  self
}

///|
pub extend FragmentManagerNonConfig with IsFragmentManagerNonConfig::{
  as_fragment_manager_non_config,
}

///|
pub impl @JavaLang.IsObject for FragmentManagerNonConfig with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FragmentManagerNonConfig with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] FragmentManagerNonConfig::cast(
  obj : T,
) -> FragmentManagerNonConfig? {
  @JniRuntime.cast(obj.as_jobject())
}
