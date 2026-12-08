///|
/// Docs: <https://developer.android.com/reference/androidx/work/Constraints.Companion>
/// java: androidx.work.Constraints$Companion
pub struct Constraints_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Constraints_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Constraints_Companion with fn from_jobject(
  obj,
) {
  Constraints_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for Constraints_Companion with fn static_class_name() {
  Some(b"androidx/work/Constraints$Companion")
}

///|
pub impl Eq for Constraints_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Constraints_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Constraints_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Constraints_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Constraints_Companion with Eq::{equal, not_equal}

///|
pub extend Constraints_Companion with Hash::{hash_combine, hash}

///|
pub extend Constraints_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for Constraints_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Constraints_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Constraints_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraints_Companion {
  fn as_constraints_companion(Self) -> Constraints_Companion
}

///|
pub impl IsConstraints_Companion for Constraints_Companion with fn as_constraints_companion(
  self,
) {
  self
}

///|
pub extend Constraints_Companion with IsConstraints_Companion::{
  as_constraints_companion,
}

///|
pub impl @JavaLang.IsObject for Constraints_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Constraints_Companion with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] Constraints_Companion::cast(
  obj : T,
) -> Constraints_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
